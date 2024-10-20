From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] detect-it-easy: init at 3.09
Date: Sun, 20 Oct 2024 11:29:47 +0000
Message-ID: <349841.rc1807781493@nixpkgs.nixlore.dev>
In-Reply-To: <349841.patch.d6cd2901a282@nixpkgs.nixlore.dev>
References: <349841@nixpkgs.nixlore.dev> <349841.patch.d6cd2901a282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349841#discussion_r1807781493
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/detect-it-easy/package.nix b/pkgs/by-name/de/detect-it-easy/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    cp build/release/die $out/bin/die
> +    cp build/release/diec $out/bin/diec
> +    cp build/release/diel $out/bin/diel
> +    mkdir -p $out/share/icons/hicolor/256x256/apps/
> +    mkdir -p $out/lib/share/icons/
> +    cp icons/main.ico $out/lib/share/icons/die.ico
> +    magick icons/main.ico -thumbnail 256x256 -flatten $out/share/icons/hicolor/256x256/apps/die.png
> +  '';

```suggestion
  # work around wrongly created dirs in `install.sh`
  # https://github.com/horsicq/DIE-engine/issues/110
  preInstall = ''
    mkdir -p $out/bin
    mkdir -p $out/share/applications
    mkdir -p $out/share/icons
  '';
```

I noticed errors in the build log, see horsicq/DIE-engine#110
Please document your reasons for workarounds and ideally report errors you find.
