From: "Tochiaha" <Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ophcrack-cli: init at 3.8.0
Date: Tue, 27 Feb 2024 08:34:10 +0000
Message-ID: <290113.rc1503833300@nixpkgs.nixlore.dev>
In-Reply-To: <290113.rc1503112999@nixpkgs.nixlore.dev>
References: <290113@nixpkgs.nixlore.dev> <290113.rc1503112999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290113#discussion_r1503833300
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/ophcrack-cli/package.nix b/pkgs/by-name/op/ophcrack-cli/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  };
> +  nativeBuildInputs = [ autoreconfHook libtool libsForQt5.wrapQtAppsHook ];
> +  buildInputs = [ pkg-config zlib openssl freetype fontconfig libsForQt5.qtcharts gcc expat ];
> +  dontWrapQtApps = true;
> +  configureFlags = [ "CFLAGS=-I/usr/include/libxml2/libxml, --disable-gui" ];
> +  buildPhase = ''
> +    make
> +  '';

packaging the software without GCC will result in error, and the same applies when using pkg-config alone but when both GCC and pkg-config are used the software compiles correctly.
