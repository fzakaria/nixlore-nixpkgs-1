From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imsprog: init at 1.3.2; nixos/programs/imsprog: init
Date: Fri, 01 Mar 2024 13:19:02 +0000
Message-ID: <291442.rc1508982246@nixpkgs.nixlore.dev>
In-Reply-To: <291442.rc1504507055@nixpkgs.nixlore.dev>
References: <291442@nixpkgs.nixlore.dev> <291442.rc1504507055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291442#discussion_r1508982246
X-GitHub-Login: AndersonTorres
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

Shouldn't this be `libsForQt5.qtbase` instead? Why the qt5?
