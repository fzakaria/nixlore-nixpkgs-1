From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions.guillotine: package manually
Date: Sat, 29 Jun 2024 21:27:28 +0000
Message-ID: <322835.rc1659995412@nixpkgs.nixlore.dev>
In-Reply-To: <322835.patch.b6ae22c2417f@nixpkgs.nixlore.dev>
References: <322835@nixpkgs.nixlore.dev> <322835.patch.b6ae22c2417f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322835#discussion_r1659995412
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/guillotine/default.nix b/pkgs/desktops/gnome/extensions/guillotine/default.nix
> @@ -0,0 +1,54 @@
> +{
> +  stdenv,
> +  lib,
> +  fetchFromGitLab,
> +  glib
> +}:
> +
> +stdenv.mkDerivation rec {

Most people nowadays supply `mkDerivation` a function that has the `finalAttrs` argument. It's consider better than using `rec` in such a large scope. It also makes overriding easier.
