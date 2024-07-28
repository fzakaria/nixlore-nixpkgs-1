From: "heyimnova" <heyimnova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] quickgui: 1.2.8 -> 1.2.10
Date: Sun, 28 Jul 2024 23:56:30 +0000
Message-ID: <323381.rc1694374951@nixpkgs.nixlore.dev>
In-Reply-To: <323381.patch.671664343de6@nixpkgs.nixlore.dev>
References: <323381@nixpkgs.nixlore.dev> <323381.patch.671664343de6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323381#discussion_r1694374951
X-GitHub-Login: heyimnova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/quickgui/default.nix b/pkgs/applications/virtualization/quickgui/default.nix
> @@ -1,67 +1,60 @@
> [...]
> +, flutter
>  , gnome
> +, quickemu
>  }:
> -
> -stdenvNoCC.mkDerivation rec {
> +let
> +  runtimeBinDependencies = [ gnome.zenity ];

quickemu needs to be in here too or quickgui will not work. If quickemu is already in your PATH then quickgui will use it but if it isn't already installed then it needs to be added to the PATH here.
(Also gnome.zenity has been updated to zenity)
