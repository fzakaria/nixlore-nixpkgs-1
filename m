From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nagstamon: 3.14.0 -> 3.16.2
Date: Fri, 15 Nov 2024 15:50:37 +0000
Message-ID: <349714.rc1844089016@nixpkgs.nixlore.dev>
In-Reply-To: <349714.patch.250ac961c138@nixpkgs.nixlore.dev>
References: <349714@nixpkgs.nixlore.dev> <349714.patch.250ac961c138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349714#discussion_r1844089016
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nagstamon/default.nix b/pkgs/tools/misc/nagstamon/default.nix
> @@ -1,25 +1,58 @@
> [...]
> -     beautifulsoup4 keyring requests-kerberos lxml dbus-python python-dateutil pysocks ];
> +  buildInputs = [
> +    qt6.qtmultimedia
> +    qt6.qtbase
> +    qt6.qtsvg
> +  ];
> +
> +  # Correction : buildSystem -> nativeBuildInputs

Don't rename, those attr names are what the docs use. They probably want to do something under the hood with them in the future.

Keep the wrapQtAppsHook in nativeBuildInputs
