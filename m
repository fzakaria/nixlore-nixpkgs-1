From: "pawsen" <pawsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscad: add wrapGAppsHook
Date: Tue, 05 Mar 2024 15:59:29 +0000
Message-ID: <293007.rc1513083140@nixpkgs.nixlore.dev>
In-Reply-To: <293007.rc1511820185@nixpkgs.nixlore.dev>
References: <293007@nixpkgs.nixlore.dev> <293007.rc1511820185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293007#discussion_r1513083140
X-GitHub-Login: pawsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openscad-unstable/package.nix b/pkgs/by-name/op/openscad-unstable/package.nix
> @@ -95,6 +96,7 @@ clangStdenv.mkDerivation rec {
>      python3
>      libsForQt5.qt5.wrapQtAppsHook
>      llvmPackages.bintools
> +    wrapGAppsHook

Good question. Tbh, I don't know.
`wrapQtAppsHook` seems to be required for packaging Qt apps, https://nixos.wiki/wiki/Qt#Packaging.
`wrapGAppsHook` is only for `GLib`/`GSettings`, https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-hooks

I do not know how the hooks actually works or affects the different `preFix`- phases or `fixupOutputHooks`. Maybe you can help me figure that out?
