From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ironbar: 0.14.1 -> 0.15.0; added feature checks
Date: Tue, 30 Apr 2024 11:29:46 +0000
Message-ID: <307726.rc1584629466@nixpkgs.nixlore.dev>
In-Reply-To: <307726.patch.3567088dfebd@nixpkgs.nixlore.dev>
References: <307726@nixpkgs.nixlore.dev> <307726.patch.3567088dfebd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307726#discussion_r1584629466
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ir/ironbar/package.nix b/pkgs/by-name/ir/ironbar/package.nix
> @@ -56,16 +64,31 @@ rustPlatform.buildRustPackage rec {
> [...]
> -      --prefix XDG_DATA_DIRS : "${shared-mime-info}/share"
> +          --prefix XDG_DATA_DIRS : "${gdk-pixbuf}/share"
> +          --prefix XDG_DATA_DIRS : "${librsvg}/share"
> +          --prefix XDG_DATA_DIRS : "${webp-pixbuf-loader}/share"
> +          --prefix XDG_DATA_DIRS : "${shared-mime-info}/share"
> +
> +          # gtk-launch
> +          --suffix PATH : "${lib.makeBinPath [ gtk3 ]}"

Indentation is broken here. Should have 4 leading spaces on each line.
