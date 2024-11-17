From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 2048-qt: init at 0.1.7
Date: Sun, 17 Nov 2024 15:53:39 +0000
Message-ID: <284073.rc1845495522@nixpkgs.nixlore.dev>
In-Reply-To: <284073.patch.e4833312b3c3@nixpkgs.nixlore.dev>
References: <284073@nixpkgs.nixlore.dev> <284073.patch.e4833312b3c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284073#discussion_r1845495522
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_2/_2048-qt/package.nix b/pkgs/by-name/_2/_2048-qt/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  ];
> +
> +  preConfigure = ''
> +    sed -i 's|/opt/$${TARGET}/bin|'"`echo $out`"'/bin|' deployment.pri
> +  '';
> +
> +  postInstall = ''
> +    install -D -m644 res/icons/16x16/apps/${pname}.png "$out/share/icons/hicolor/16x16/apps/${pname}.png"

Don't use pname #277994
