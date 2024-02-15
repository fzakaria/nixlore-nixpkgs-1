From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inochi-creator: init at 0.8.4, inochi-session: init at 0.8.3
Date: Thu, 15 Feb 2024 18:20:17 +0000
Message-ID: <288841.rc1491432856@nixpkgs.nixlore.dev>
In-Reply-To: <288841.rc1490230758@nixpkgs.nixlore.dev>
References: <288841@nixpkgs.nixlore.dev> <288841.rc1490230758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288841#discussion_r1491432856
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inochi-session/package.nix b/pkgs/by-name/in/inochi-session/package.nix
> @@ -0,0 +1,159 @@
> [...]
> +    })
> +  ];
> +
> +  preFixup = ''
> +    patchelf $out/bin/inochi-session --add-needed cimgui.so
> +  '';
> +
> +  dontStrip = true; # symbol lookup error: undefined symbol: , version

The second also works and is probably cleaner. See https://github.com/NixOS/nixpkgs/pull/281753/commits/3f89316af000885845d34c9a6776d8344af6a4c9 for instance.
