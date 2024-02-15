From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inochi-creator: init at 0.8.4, inochi-session: init at 0.8.3
Date: Thu, 15 Feb 2024 19:26:15 +0000
Message-ID: <288841.rc1491518763@nixpkgs.nixlore.dev>
In-Reply-To: <288841.rc1490230758@nixpkgs.nixlore.dev>
References: <288841@nixpkgs.nixlore.dev> <288841.rc1490230758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288841#discussion_r1491518763
X-GitHub-Login: TomaSajt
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

No matter what I seem to do, I cannot get this to work with any of the methods you listed. With `--add-rpath $out/lib` it can't even find `libc`.
