From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk: 9.2.6 -> 9.5.0
Date: Sun, 27 Jul 2025 12:40:02 +0000
Message-ID: <417613.rc2233963263@nixpkgs.nixlore.dev>
In-Reply-To: <417613.rc2233672551@nixpkgs.nixlore.dev>
References: <417613@nixpkgs.nixlore.dev> <417613.rc2233672551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417613#discussion_r2233963263
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headlessDisplayHook/package.nix b/pkgs/by-name/he/headlessDisplayHook/package.nix
> @@ -0,0 +1,17 @@
> +{
> +  lib,
> +  stdenv,
> +  makeSetupHook,
> +  xvfb,
> +  mesa,
> +}:
> +if stdenv.hostPlatform.isLinux then

Yes, and it'll be around for all the subsequent phases, which we don't want. Just run the tests in `xvfb-run`.
