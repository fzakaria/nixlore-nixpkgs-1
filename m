From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imsprog: init at 1.3.2; nixos/programs/imsprog: init
Date: Tue, 27 Feb 2024 16:15:03 +0000
Message-ID: <291442.rc1504540896@nixpkgs.nixlore.dev>
In-Reply-To: <291442.rc1504507055@nixpkgs.nixlore.dev>
References: <291442@nixpkgs.nixlore.dev> <291442.rc1504507055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291442#discussion_r1504540896
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imsprog/package.nix b/pkgs/by-name/im/imsprog/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    substituteInPlace IMSProg_programmer/other/IMSProg.desktop \
> +      --replace "Exec=/usr/bin/IMSProg" "Exec=$out/bin/IMSProg" \
> +      --replace "Icon=/usr/share/pixmaps/IMSProg64.png" "Icon=$out/share/pixmaps/IMSProg64.png" \
> +      --replace "Path=/usr/bin/" "Path=$out/bin/"
> +  '';
> +
> +  nativeBuildInputs = [ cmake pkg-config makeWrapper ];
> +  buildInputs = with libsForQt5; [ qt5.qtbase ] ++ [ libusb1 ];

Wdym? I have divided the buildInputs into two lists, the first with libsForQt5 namespace, and the second without. I thought that this package requires more qt dependencies, so with only one qt package it is useless, I can combine these lists.
