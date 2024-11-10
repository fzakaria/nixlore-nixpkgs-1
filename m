From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freej2me: init at 0-unstable-2024-02-16
Date: Sun, 10 Nov 2024 12:56:32 +0000
Message-ID: <326677.rc1835688788@nixpkgs.nixlore.dev>
In-Reply-To: <326677.patch.fa05a68ae0e8@nixpkgs.nixlore.dev>
References: <326677@nixpkgs.nixlore.dev> <326677.patch.fa05a68ae0e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326677#discussion_r1835688788
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freej2me/package.nix b/pkgs/by-name/fr/freej2me/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +    ant
> +    make -C src/libretro
> +
> +    runHook postBuild
> +  '';
> +
> +  installPhase = let
> +    mk-script-bin = front-end: writeShellScriptBin front-end ''

Isn't this just reinventing the wheel that is `makeWrapper`?
