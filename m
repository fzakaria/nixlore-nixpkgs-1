From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xenia-canary: init at 0-unstable-2025-06-07
Date: Mon, 09 Jun 2025 13:02:01 +0000
Message-ID: <415209.rc2135681909@nixpkgs.nixlore.dev>
In-Reply-To: <415209.patch.5616ef6f54ea@nixpkgs.nixlore.dev>
References: <415209@nixpkgs.nixlore.dev> <415209.patch.5616ef6f54ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415209#discussion_r2135681909
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xenia-canary/package.nix b/pkgs/by-name/xe/xenia-canary/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    cp -a ./build/bin/*/*/* $out/bin/
> +    runHook postInstall
> +  '';
> +

```suggestion
  desktopItems = [
    (makeDesktopItem {
      name = "xenia-canary";
      desktopName = "Xenia Canary";
      genericName = "Xbox 360 Emulator";
      comment = "Xbox 360 Emulator Research Project";
      icon = "xenia-canary";
      categories = [
        "Game"
        "Emulator"
      ];
      keywords = [ "xbox" ];
    })
  ];
```
