From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/14]_u-config:_0.33.1_=E2=86=92_0.34.0?=
Date: Sun, 06 Apr 2025 20:36:51 +0000
Message-ID: <396618.rc2030263969@nixpkgs.nixlore.dev>
In-Reply-To: <396618.patch.2eb1e8a66d78@nixpkgs.nixlore.dev>
References: <396618@nixpkgs.nixlore.dev> <396618.patch.2eb1e8a66d78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396618#discussion_r2030263969
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/u-/u-config-unwrapped/package.nix b/pkgs/by-name/u-/u-config-unwrapped/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +    runHook preCheck
> +
> +    ${lib.getExe pkgsBuildBuild.stdenv.cc} -o tests test_main.c
> +    ./tests
> +
> +    runHook postCheck
> +  '';
> +

from @marcin-serwin prs
```suggestion

     versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";
     doInstallCheck = true;

```
