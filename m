From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cutentr: init at 0.3.3
Date: Sun, 30 Mar 2025 19:55:18 +0000
Message-ID: <394476.rc2020239598@nixpkgs.nixlore.dev>
In-Reply-To: <394476.patch.7324d72a73ae@nixpkgs.nixlore.dev>
References: <394476@nixpkgs.nixlore.dev> <394476.patch.7324d72a73ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394476#discussion_r2020239598
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cutentr/package.nix b/pkgs/by-name/cu/cutentr/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    cp -r cutentr $out/bin
> +
> +    install -m 444 -D "${desktopItem}/share/applications/"* \
> +      -t $out/share/applications/
> +

instead you should use:
```
  desktopItems = lib.singleton (makeDesktopItem {
    name = "cuteNTR";
    desktopName = "cuteNTR";
    icon = "cutentr";
    exec = "cutentr";
    categories = [ "Game" ];
  });
