From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] devcontainers-cli: init at 0.54.1
Date: Mon, 04 Dec 2023 23:27:26 +0000
Message-ID: <271392.rc1414630260@nixpkgs.nixlore.dev>
In-Reply-To: <271392.patch.09c7fc89fc9b@nixpkgs.nixlore.dev>
References: <271392@nixpkgs.nixlore.dev> <271392.patch.09c7fc89fc9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271392#discussion_r1414630260
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/devcontainers-cli/default.nix b/pkgs/development/tools/devcontainers-cli/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  postFixup = ''
> +    cat <<EOF > $out/bin/devcontainer
> +    #!${nodejs_18}/bin/node
> +      require('$out/dist/spec-node/devContainersSpecCLI');
> +    EOF
> +
> +    chmod +x $out/bin/devcontainer

The program doesn't work properly unless you have git and docker installed.

```console
[nix-shell:~/git/example-devcontainer-project]$ devcontainer build --workspace-folder .
[6 ms] @devcontainers/cli 0.54.1. Node.js v18.18.2. linux 6.1.55 x64.
[82 ms] Failed to fetch control manifest: unable to get local issuer certificate
Error: spawn docker ENOENT
    at ChildProcess._handle.onexit (node:internal/child_process:284:19)
    at onErrorNT (node:internal/child_process:477:16)
    at process.processTicksAndRejections (node:internal/process/task_queues:82:21)
{"outcome":"error","message":"spawn docker ENOENT","description":"An error occurred building the container."}
```

Also, we could probably shorten it down with a `makeWrapper` like @drupol suggested. Something like this?

```suggestion
    makeWrapper "${nodejs_18}/bin/nodejs" "$out/bin/devcontainer" \
      --add-flags "$out/dist/spec-node/devContainersSpecCLI" \
      --prefix PATH : ${lib.makeBinPath [ git docker ]}
```
