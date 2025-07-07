From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stalwart-mail: Fix spam-filter missing from `/etc`
Date: Mon, 07 Jul 2025 22:07:51 +0000
Message-ID: <422909.rc2191079934@nixpkgs.nixlore.dev>
In-Reply-To: <422909.patch.c8bd8fc51f6d@nixpkgs.nixlore.dev>
References: <422909@nixpkgs.nixlore.dev> <422909.patch.c8bd8fc51f6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422909#discussion_r2191079934
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-mail/webadmin.nix b/pkgs/by-name/st/stalwart-mail/webadmin.nix
> @@ -14,65 +15,67 @@
>    zip,
>  }:
>  
> -rustPlatform.buildRustPackage rec {
> -  pname = "webadmin";
> -  version = "0.1.27";
> +rustPlatform.buildRustPackage (
> +  finalAttrs: with finalAttrs; {

nit; I'd avoid the use of `with finalAttrs`, I think it makes it less clear what attributes are in scope and where they come from. Just use `finalAttrs.<attr>` instead, there aren't that many uses I believe (and also avoids the massive whitespace change I think)
