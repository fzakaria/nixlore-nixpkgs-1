From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixel-code: init at 2.1
Date: Wed, 10 Apr 2024 14:09:01 +0000
Message-ID: <295147.rc1559516030@nixpkgs.nixlore.dev>
In-Reply-To: <295147.rc1559501396@nixpkgs.nixlore.dev>
References: <295147@nixpkgs.nixlore.dev> <295147.rc1559501396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295147#discussion_r1559516030
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixel-code/package.nix b/pkgs/by-name/pi/pixel-code/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    hash = "sha256-qu55qXcDL6YIyiFavysI9O2foccvu2Hyw7/JyIMXYv4=";
> +    stripRoot=false;
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -D -m444 -t $out/share/fonts/opentype $src/otf/*.otf

I'm guessing that does not make or break things. I was able to test this font on my system using the current install location and I see a lot of other font packages doing the same thing (for example https://github.com/nixos/nixpkgs/blob/master/pkgs/data/fonts/raleway/default.nix#L16..L16).
