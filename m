From: "flurie" <flurie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bazel 7.1 -> 7.3
Date: Sat, 19 Oct 2024 19:59:15 +0000
Message-ID: <338264.c2424179704@nixpkgs.nixlore.dev>
In-Reply-To: <338264@nixpkgs.nixlore.dev>
References: <338264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338264#issuecomment-2424179704
X-GitHub-Login: flurie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah it looks like the `HOME` override doesn't work for darwin because it uses a different default output root. If I specify the output root, it fails on this:
```
error: builder for '/nix/store/aqz2kvg46ra3fwaaklls2li5972lsddw-bazelDeps.drv' failed with exit code 37;
       last 17 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/c4y3gq577yvjgy6nn90qmx9x501jz15c-bazel-7.3.1-dist.zip
       > source root is .
       > Running phase: patchPhase
       > applying patch /nix/store/jghsrq93v25j6d6zkizx8ilbzpc544ac-test_source_sort.patch
       > patching file src/test/shell/bazel/list_source_repository.bzl
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > here!
       > /private/tmp/nix-build-bazelDeps.drv-0/bazel_src
       > here too!
       > Extracting Bazel installation...
       > Starting local Bazel server and connecting to it...
       > Server crashed during startup. Now printing /private/tmp/nix-build-bazelDeps.drv-0/output_root/1f90a375f58569e8f4bcdc6145ad9689/server/jvm.out
       > OpenJDK 64-Bit Server VM warning: Options -Xverify:none and -noverify were deprecated in JDK 13 and will likely be removed in a future release.
       > FATAL: CHECK failed: (suspend_state.connect_port) != (0):
       For full logs, run 'nix log /nix/store/aqz2kvg46ra3fwaaklls2li5972lsddw-bazelDeps.drv'.
error: 1 dependencies of derivation '/nix/store/mr55lglaq7wd95hvc04v8yxa7n9cy5nd-bazel-7.3.1.drv' failed to build
```

which appears to be related to [this open issue](https://github.com/bazelbuild/bazel/issues/17751) that we have fixed with a patch. Unfortunately, it looks like we can't build Bazel 7 on darwin with sandboxing turned on if we want to use this bootstrapping method. I see a couple immediate options:

- accept that this won't build in a sandbox on darwin, get some others to confirm that it builds/runs in darwin without sandboxing
- fork Bazel and build a release with the patch applied that we can use to bootstrap our Bazel build

There may be some better/more nuanced options as well.
