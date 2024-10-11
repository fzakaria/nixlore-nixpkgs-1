From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] limo: init at 1.0.8.2; libloot: init at 0.24.1
Date: Fri, 11 Oct 2024 00:57:10 +0000
Message-ID: <342877.rc1796281705@nixpkgs.nixlore.dev>
In-Reply-To: <342877.patch.b5711fd002a7@nixpkgs.nixlore.dev>
References: <342877@nixpkgs.nixlore.dev> <342877.patch.b5711fd002a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342877#discussion_r1796281705
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limo/package.nix b/pkgs/by-name/li/limo/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    libsForQt5.qtbase
> +    libsForQt5.qtsvg
> +    libsForQt5.qtwayland
> +  ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeFeature "LIBUNRAR_INCLUDE_DIR" "${lib.getDev unrar}/include/unrar")
> +    (lib.cmakeFeature "LIBUNRAR_PATH" "unrar")

Is unrar a hard requirement? It'd be nice to have a free `limo` and an unfree `limo-rar`, perhaps by adding an overridable `withRar` argument?
