From: "juuyokka" <juuyokka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: init darwin at 7.5.1
Date: Mon, 29 Apr 2024 08:09:48 +0000
Message-ID: <286188.rc1582680459@nixpkgs.nixlore.dev>
In-Reply-To: <286188.rc1582646340@nixpkgs.nixlore.dev>
References: <286188@nixpkgs.nixlore.dev> <286188.rc1582646340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286188#discussion_r1582680459
X-GitHub-Login: juuyokka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
> @@ -1,6 +1,4 @@
> -{ hostPlatform, callPackage }: {
> -  signal-desktop = if hostPlatform.system == "aarch64-linux"
> -    then callPackage ./signal-desktop-aarch64.nix { }
> -    else callPackage ./signal-desktop.nix { };
> -  signal-desktop-beta = callPackage ./signal-desktop-beta.nix{ };
> +{ targetPlatform, callPackage }: {
> +  signal-desktop = callPackage ./signal-desktop-${targetPlatform.system}.nix { };

Perhaps we could do something like this?
```suggestion
  signal-desktop =
    let
      default = callPackage ./signal-desktop-x86_64-linux.nix { };
      supportedPlatforms = default.meta.platforms;
      inherit (targetPlatform) system;
    in
    if builtins.elem system supportedPlatforms
    then callPackage ./signal-desktop-${system}.nix { }
    else default;
```
Or we could use `builtins.pathExists` like this
```suggestion
  signal-desktop =
    let
      path = ./signal-desktop-${targetPlatform.system}.nix;
      default = ./signal-desktop-x86_64-linux.nix;
    in
    if builtins.pathExists path
    then callPackage path { }
    else callPackage default { };
```
I think I prefer the latter. Evaluating `meta` in the first one would work but it's harder to follow.
