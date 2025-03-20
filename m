From: "jhol" <jhol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: add `CMD` override support to `streamNixShellImage`
Date: Thu, 20 Mar 2025 19:14:26 +0000
Message-ID: <387173.c2741436282@nixpkgs.nixlore.dev>
In-Reply-To: <387173@nixpkgs.nixlore.dev>
References: <387173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387173#issuecomment-2741436282
X-GitHub-Login: jhol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Edit: Added details about `fakeRootCommands` overrides.**

@commiterate and I have been collaborating extensively behind the scenes.

For context, I have been using Nix to build docker images for CI jobs that are run by the GitLab-CI K8S backend using `dockerTools.buildNixShellImage` for nearly 2-years. While doing this, I encountered several issues, which eventually lead me to create a fork of `dockerTools`, chiefly to correct the issues described here: https://github.com/NixOS/nixpkgs/issues/211454

The core of the issue is that up until now, `dockerTools` has been too restrictive. All the `buildImage` derivation functions are wrappers around `streamImage` derivation functions. There was previously no way to modify the output of a docker image unless the `buildImage` wrapper provided an explicit mechanism to pass configuration through to the `streamImage` derivation, which in many cases it did not.

For `dockerTools.buildNixShellImage`, the image behaves correctly, if it is executed through the `ENTRYPOINT`, however GitLab-CI K8S ignores the `ENTRYPOINT` in multiple cases. With this PR, it is now possible to build a Nix shell GitLab-CI K8S compatible docker image much more simply:

```nix
    buildGitLabCIDockerImage =
      {
        drv,
        name ? drv.name + "-env",
        tag ? "latest",
      }:
      dockerTools.writeImageStream {
        compressor = "none";
        stream =
          (dockerTools.streamNixShellImage {
            inherit name tag;

            includeBuildDerivation = false;

            # Prevent the source from being bundled into the docker image
            drv = drv.overrideAttrs (old: {
              src = null;
            });
          }).override
            (prev: {
              config = prev.config // {
                Env = prev.config.Env ++ [
                  "PATH=${
                    lib.makeBinPath [
                      bash
                      coreutils
                      gnugrep
                    ]
                  }"
                ];
              };

              # Create /tmp
              fakeRootCommands = prev.fakeRootCommands + ''
                mkdir ./tmp
                chmod ugo+rwx ./tmp
              '';
            });
      };
```

My remarks about the PR are as follows:

 1. This PR factors out common output compression code into `dockerTools.writeImageStream` from the `buildImage` derivation functions. This significantly reduces code duplication.
 
 2. Because `writeImageStream` is public, users can now make custom `streamImage` functions - either from scratch, or by overriding those provided by `dockerTools`.

 3. This PR adds a new `compressor` parameter to the `buildImage` functions. Previously, only gzip was supported. Support for zstd is a welcome addition.

    In my use-case, all images are immediately decompressed for local execution, or upload to a Docker registry, so compression is a waste of CPU time. Having the the option to disable compression of the tar output is a great improvement.
 
 4. For GitLab-CI K8s, an override to the `PATH` is required, because GitLab-CI K8S pipeline supervision mechanism expects to be able to run `/bin/sh` and then execute `touch`, `chmod` and `grep` without respecting the `ENTRYPOINT`. Without overriding the `PATH`, execution gets stuck after the message `Executing "step_script" stage of the job script`. 
 
    This PR allows users to override the docker image environment variables, which was not previously possible. Making the `streamImage` derivation functions overridable is a valuable escape hatch when some customization of the image is simply unavoidable.

 5. Sometimes it is necessary to make additions to the root file-system of the image outside the nix store. For example, Wine requires a temporary at `/tmp` to function. Previously the `fakeRootCommands` were not configurable, but now they can be overridden very simply.

 6. The ability to override renders the `extraContentList` parameter of `streamNixShellImage` redundant. However, @commiterate has retained it to maintain compatibility.

 7. In my `dockerTools.buildNixShellImage` fork, I moved the content of the `rcfile` into `/etc/profile` so that the Nix shell environment could be initialized when running `/bin/sh --login` in the image. This was necessary because the GitLab-CI K8s backend also ignores the `ENTRYPOINT` variable for script commands by default, so I needed a way to manually trigger the shell initialization.

    This was not a particularly satisfactory solution because it required all script commands in `.gitlab-ci.yml` to be wrapped in `/bin/sh --login -c "..."`, otherwise each command would be executed without the shell initialization script causing the shell `PATH` to be nearly empty, meaning that no script commands could run.
 
    However, we discovered that if the variable `FF_KUBERNETES_HONOR_ENTRYPOINT` is set to `1`, this causes the GitLab-CI K8s backend to run commands through `ENTRYPOINT` as expected.
    
    Setting this variable fixes the execution of script commands, so that no `/etc/profile` file required. However, an override to the `PATH` environment variable is still required prevent failures in the pipeline supervision mechanism mentioned above.

For these reasons, I would very much like to see these changes included into `dockerTools`. Once they are accepted, my fork can be retired.
