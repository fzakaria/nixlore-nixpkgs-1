From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stalwart-mail: Fix spam-filter missing from `/etc`
Date: Mon, 07 Jul 2025 22:34:44 +0000
Message-ID: <422909.rc2191109571@nixpkgs.nixlore.dev>
In-Reply-To: <422909.rc2191079934@nixpkgs.nixlore.dev>
References: <422909@nixpkgs.nixlore.dev> <422909.rc2191079934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422909#discussion_r2191109571
X-GitHub-Login: norpol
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

yeah I thought to be smart and then ran into the whitespace change, I'll adjust it :)
