From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextflow: 22.10.6 -> 24.08.0-edge + remove buildFHSEnv + compile from source + add tests
Date: Mon, 23 Sep 2024 06:42:06 +0000
Message-ID: <339197.rc1770836939@nixpkgs.nixlore.dev>
In-Reply-To: <339197.patch.f481bad1e7ca@nixpkgs.nixlore.dev>
References: <339197@nixpkgs.nixlore.dev> <339197.patch.f481bad1e7ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339197#discussion_r1770836939
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/nextflow/default.nix b/pkgs/development/interpreters/nextflow/default.nix
> @@ -1,54 +1,97 @@
> [...]
>    '';
>  
> +  passthru.tests.default = nixosTests.nextflow;
> +  # versionCheckHook doesn't work as of 2024-09-23.
> +  # See https://github.com/NixOS/nixpkgs/pull/339197#issuecomment-2363495060
> +  passthru.tests.version = testers.testVersion {
> +    package = finalAttrs.finalPackage;
> +    command = "HOME=$TMPDIR nextflow -version";

nit2:

```suggestion
    command = "env HOME=$TMPDIR nextflow -version";
```
