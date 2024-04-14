From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xiasl: init at 1.1.67
Date: Sun, 14 Apr 2024 00:56:52 +0000
Message-ID: <302104.rc1564355157@nixpkgs.nixlore.dev>
In-Reply-To: <302104.rc1563958490@nixpkgs.nixlore.dev>
References: <302104@nixpkgs.nixlore.dev> <302104.rc1563958490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302104#discussion_r1564355157
X-GitHub-Login: hacker1024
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

I'd rather do this one library manually as it's required due to a quirk in the build system. `autoPatchelfHook` could let future mistakes slip through unnoticed.
