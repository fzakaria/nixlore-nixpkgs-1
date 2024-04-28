From: "juuyokka" <juuyokka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: init darwin at 7.5.1
Date: Sun, 28 Apr 2024 23:16:45 +0000
Message-ID: <286188.rc1582434240@nixpkgs.nixlore.dev>
In-Reply-To: <286188.rc1582415843@nixpkgs.nixlore.dev>
References: <286188@nixpkgs.nixlore.dev> <286188.rc1582415843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286188#discussion_r1582434240
X-GitHub-Login: juuyokka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
> @@ -1,6 +1,9 @@
> [...]
> -    then callPackage ./signal-desktop-aarch64.nix { }
> -    else callPackage ./signal-desktop.nix { };
> +  signal-desktop = {
> +    aarch64-linux = callPackage ./signal-desktop-aarch64.nix { };
> +    x86_64-linux = callPackage ./signal-desktop.nix { };
> +    aarch64-darwin = callPackage ./signal-desktop-aarch64-darwin.nix { };
> +    x86_64-darwin = callPackage ./signal-desktop-darwin.nix { };
> +  }.${hostPlatform.system};

Done. I also combined this with @RossComputerGuy's suggestion to change `hostPlatform` to `targetPlatform`.
