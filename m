From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xiasl: init at 1.1.67
Date: Sun, 14 Apr 2024 06:43:54 +0000
Message-ID: <302104.rc1564508902@nixpkgs.nixlore.dev>
In-Reply-To: <302104.rc1563958490@nixpkgs.nixlore.dev>
References: <302104@nixpkgs.nixlore.dev> <302104.rc1563958490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302104#discussion_r1564508902
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xi/xiasl/package.nix b/pkgs/by-name/xi/xiasl/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  '';
> +
> +  postInstall = ''
> +    install -Dm644 icon.png "$out/share/pixmaps/xiasl.png"
> +  '';
> +
> +  preFixup = ''
> +    patchelf --add-rpath '${lib.makeLibraryPath [ libsForQt5.qscintilla ]}' "$out/bin/Xiasl"

> autoPatchelfHook could let future mistakes slip through unnoticed.

But how? `runtimeDependencies` are always added in the same way you used.
