From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtkclipblock: init at 0.2.2
Date: Fri, 05 Jan 2024 13:10:39 +0000
Message-ID: <272092.rc1442857968@nixpkgs.nixlore.dev>
In-Reply-To: <272092.rc1442819723@nixpkgs.nixlore.dev>
References: <272092@nixpkgs.nixlore.dev> <272092.rc1442819723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272092#discussion_r1442857968
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtkclipblock/package.nix b/pkgs/by-name/gt/gtkclipblock/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  };
> +in
> +stdenv.mkDerivation {
> +  inherit pname version src;
> +
> +  nativeBuildInputs = [ meson cmake ninja pkg-config ];
> +
> +  buildInputs = [ gtk2 gtk3 gtk4 ];

@SuperSandro2000 the upstream code is written in an all-or-nothing fashion. If some of these libs are not present the code ignores all of them. 

(Being more accurate, it does not work unless exactly one or three of them are present.)
