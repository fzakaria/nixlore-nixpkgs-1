From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qqmusic: init at 1.1.5
Date: Thu, 28 Nov 2024 07:01:07 +0000
Message-ID: <312961.rc1861610775@nixpkgs.nixlore.dev>
In-Reply-To: <312961.patch.e7ce805987b8@nixpkgs.nixlore.dev>
References: <312961@nixpkgs.nixlore.dev> <312961.patch.e7ce805987b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312961#discussion_r1861610775
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qq/qqmusic/package.nix b/pkgs/by-name/qq/qqmusic/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +    cp -r usr/* $out/
> +
> +    rm -rf $out/opt/swiftshader
> +    ln -sf ${libglvnd}/lib $out/opt/swiftshader
> +
> +    mkdir -p $out/bin
> +    makeWrapper $out/opt/qqmusic $out/bin/qqmusic \
> +      --argv0 "qqmusic" \

```suggestion
      --inherit-argv0 \
```
Unless I'm mistaken, that will have the same effect. But you can leave it as is too.
