From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] c3c: add version check
Date: Mon, 17 Jun 2024 19:37:53 +0000
Message-ID: <304409.rc1643347719@nixpkgs.nixlore.dev>
In-Reply-To: <304409.rc1630521114@nixpkgs.nixlore.dev>
References: <304409@nixpkgs.nixlore.dev> <304409.rc1630521114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304409#discussion_r1643347719
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/c3c/default.nix b/pkgs/development/compilers/c3c/default.nix
> @@ -50,11 +51,19 @@ llvmPackages.stdenv.mkDerivation rec {
>      runHook postCheck
>    '';
>  
> +  passthru.tests = {
> +    version = testers.testVersion {
> +      package = finalAttrs.finalPackage;
> +      command = "${lib.getExe finalAttrs.finalPackage} --version";

Removed in latest push.
