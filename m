From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk: 9.2.6 -> 9.5.0
Date: Sun, 27 Jul 2025 10:42:43 +0000
Message-ID: <417613.rc2233907075@nixpkgs.nixlore.dev>
In-Reply-To: <417613.rc2233672551@nixpkgs.nixlore.dev>
References: <417613@nixpkgs.nixlore.dev> <417613.rc2233672551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417613#discussion_r2233907075
X-GitHub-Login: qbisi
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

This headlessDisplayHook is inspired by 
https://github.com/pyvista/setup-headless-display-action/blob/7d84ae825e6d9297a8e99bdbbae20d1b919a0b19/action.yml#L118.
xvfb process will exit cleanly when we finished the build and exit sandbox environment.

cc @mwestphal , how do you setup headlessDisplay test envrionment.
