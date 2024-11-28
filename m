From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] em100: Build and include makedpfw tool
Date: Thu, 28 Nov 2024 11:44:06 +0000
Message-ID: <359734.rc1862033516@nixpkgs.nixlore.dev>
In-Reply-To: <359734.rc1861992631@nixpkgs.nixlore.dev>
References: <359734@nixpkgs.nixlore.dev> <359734.rc1861992631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359734#discussion_r1862033516
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/em100/package.nix b/pkgs/by-name/em/em100/package.nix
> @@ -27,11 +27,13 @@ stdenv.mkDerivation rec {
> [...]
>  
>    installPhase = ''
>      runHook preInstall
>      install -Dm755 em100 $out/bin/em100
> +    install -Dm755 makedpfw $out/bin/makedpfw
>      install -Dm644 60-dediprog-em100pro.rules $out/lib/udev/rules.d/dediprog_em100.rules
>      runHook postInstall
>    '';

Good point. I have some plans for the em100 tool anyway. I will rework that. Leaving this open until then.
