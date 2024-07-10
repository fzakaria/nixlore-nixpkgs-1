From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx2: 1.7.5779 -> 1.7.5919
Date: Wed, 10 Jul 2024 01:38:27 +0000
Message-ID: <324113.rc1671440197@nixpkgs.nixlore.dev>
In-Reply-To: <324113.rc1667382814@nixpkgs.nixlore.dev>
References: <324113@nixpkgs.nixlore.dev> <324113.rc1667382814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324113#discussion_r1671440197
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pc/pcsx2/shaderc-patched.nix b/pkgs/by-name/pc/pcsx2/shaderc-patched.nix
> @@ -1,20 +1,35 @@
> [...]
> +in
>  shaderc.overrideAttrs (old: {
> +  inherit version;
>    pname = "shaderc-patched-for-pcsx2";
> +  src = fetchFromGitHub {
> +    owner = "google";
> +    repo = "shaderc";
> +    rev = "v${version}";

I remember this happening a long time ago with nickel.
But I think we should not be overzealous with this.
