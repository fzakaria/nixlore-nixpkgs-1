From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apptainer, singularity: add passthru.tests.manualTests.run-image-hello-cowsay
Date: Sat, 16 Mar 2024 16:34:08 +0000
Message-ID: <295810.rc1527198141@nixpkgs.nixlore.dev>
In-Reply-To: <295810.patch.4c98af71516b@nixpkgs.nixlore.dev>
References: <295810@nixpkgs.nixlore.dev> <295810.patch.4c98af71516b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295810#discussion_r1527198141
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/generic.nix b/pkgs/applications/virtualization/singularity/generic.nix
> @@ -281,6 +282,14 @@ in
> [...]
>        };
>      };
> +    # Run the packages to test. E.g.
> +    # nix run .#apptainer.manualTests.run-image-hello-cowsay
> +    manualTests = {
> +      run-image-hello-cowsay = writeShellScriptBin "test-run-image-hello-cowsay" ''
> +        ${lib.getExe finalAttrs.finalPackage} exec ${finalAttrs.passthru.tests.image-hello-cowsay} hello \
> +          | ${lib.getExe finalAttrs.finalPackage} exec ${finalAttrs.passthru.tests.image-hello-cowsay} cowsay

Maybe

```
run-image-hello-cowsay =
  let
    singularity = getExe finalAttrs.finalPackage;
    image = finalAttrs.tests.image-hello-cowsay
  in ...
```

Also it's still not clear to me what is it we expect from passthru tests in the cross-compilation configuration, but let's limit our focus to native builds for now...
