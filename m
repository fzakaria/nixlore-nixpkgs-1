From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] graphicsmagick: 1.3.42 -> 1.3.43
Date: Sun, 24 Mar 2024 22:21:06 +0000
Message-ID: <298535.rc1536923986@nixpkgs.nixlore.dev>
In-Reply-To: <298535.rc1536916891@nixpkgs.nixlore.dev>
References: <298535@nixpkgs.nixlore.dev> <298535.rc1536916891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298535#discussion_r1536923986
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphicsmagick/imagemagick-compatibility.nix b/pkgs/by-name/gr/graphicsmagick/imagemagick-compatibility.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +stdenvNoCC.mkDerivation {
> +  pname = "graphicsmagick-imagemagick-compat";
> +  inherit (graphicsmagick) version;
> +
> +  outputs = [ "out" "man" ];
> +
> +  nativeBuildInputs = [ makeWrapper ];

Isn't `makeBinaryWrapper` only an issue for GUI applications? This is supposed to be only CLI.
