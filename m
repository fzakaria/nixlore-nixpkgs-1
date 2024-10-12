From: "poperigby" <poperigby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] limo: init at 1.0.8.2; libloot: init at 0.24.1
Date: Sat, 12 Oct 2024 20:42:23 +0000
Message-ID: <342877.rc1797774084@nixpkgs.nixlore.dev>
In-Reply-To: <342877.rc1796280792@nixpkgs.nixlore.dev>
References: <342877@nixpkgs.nixlore.dev> <342877.rc1796280792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342877#discussion_r1797774084
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limo/package.nix b/pkgs/by-name/li/limo/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    (lib.cmakeFeature "LIBUNRAR_INCLUDE_DIR" "${lib.getDev unrar}/include/unrar")
> +    (lib.cmakeFeature "LIBUNRAR_PATH" "unrar")
> +  ];
> +
> +  postInstall = ''
> +    install -Dm644 ../flatpak/io.github.limo_app.limo.png -t $out/share/icons/hicolor/512x512/apps
> +    install -Dm644 ../flatpak/io.github.limo_app.limo.desktop -t $out/share/applications
> +  '';

I think we should wait. Some central functionality is quite confusing without icons.
