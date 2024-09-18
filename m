From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edopro: init
Date: Wed, 18 Sep 2024 11:04:29 +0000
Message-ID: <342365.rc1764855359@nixpkgs.nixlore.dev>
In-Reply-To: <342365.rc1764091361@nixpkgs.nixlore.dev>
References: <342365@nixpkgs.nixlore.dev> <342365.rc1764091361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342365#discussion_r1764855359
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edopro/package.nix b/pkgs/by-name/ed/edopro/package.nix
> @@ -0,0 +1,262 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "The bleeding-edge automatic duel simulator, a fork of the YGOPro client.";
> +    homepage = "https://projectignis.github.io";
> +    changelog = "https://github.com/edo9300/edopro/releases";
> +    license = licenses.agpl3Only;
> +    maintainers = with maintainers; [ redhawk ];
> +    platforms = [ "x86_64-linux" ];

Technically, but we shouldn't waste CI time, and it'll be pretty much impossible to debug on there if stuff stops working.

Generally multi-platform support is only a thing if it's trivial (not here, edopro has macos-specific builds) or if the maintainers have test hardware. If someone is interested and has the hardware they can add support in the future.
