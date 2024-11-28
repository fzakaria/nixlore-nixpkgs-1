From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] em100: Build and include makedpfw tool
Date: Thu, 28 Nov 2024 11:48:45 +0000
Message-ID: <359734.rc1862039170@nixpkgs.nixlore.dev>
In-Reply-To: <359734.rc1861992631@nixpkgs.nixlore.dev>
References: <359734@nixpkgs.nixlore.dev> <359734.rc1861992631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359734#discussion_r1862039170
X-GitHub-Login: Atemu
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

You can simply switch over when you update to the version that has the makefile changes
