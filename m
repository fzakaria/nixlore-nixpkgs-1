From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 7.2.7 -> 8.0.2
Date: Fri, 02 May 2025 22:11:11 +0000
Message-ID: <403628.rc2072198322@nixpkgs.nixlore.dev>
In-Reply-To: <403628.patch.f31f1bf19c69@nixpkgs.nixlore.dev>
References: <403628@nixpkgs.nixlore.dev> <403628.patch.f31f1bf19c69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403628#discussion_r2072198322
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redis/package.nix b/pkgs/by-name/re/redis/package.nix
> @@ -100,15 +104,25 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook postCheck
>    '';
>  
> -  passthru.tests.redis = nixosTests.redis;
> -  passthru.serverBin = "redis-server";
> +  doInstallCheck = true;
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.pname}-server";

```suggestion
  versionCheckProgram = "${placeholder "out"}/bin/redis-server";
```
see the pname tracking issue
