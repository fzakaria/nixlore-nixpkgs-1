From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.gi-vte: add missing depencency on gdkpixbuf
Date: Mon, 19 May 2025 10:57:51 +0000
Message-ID: <408372.rc2095444113@nixpkgs.nixlore.dev>
In-Reply-To: <408372.patch.bbc93efe7175@nixpkgs.nixlore.dev>
References: <408372@nixpkgs.nixlore.dev> <408372.patch.bbc93efe7175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408372#discussion_r2095444113
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2088,6 +2088,22 @@ self: super:
>    gi-gtk_4 = self.gi-gtk_4_0_12;
>    gi-gdk_4 = self.gi-gdk_4_0_10;
>  
> +  # Missing dependency on gi-gdkpixbuf
> +  # https://github.com/haskell-gi/haskell-gi/commit/889f478456b38425eca7df42b01f85fae626f113
> +  # Fixed in 2.91.35

Could you then maybe add an assert on the version number? Otherwise we are likely to forget this hack with possiblly weird results/error messages
