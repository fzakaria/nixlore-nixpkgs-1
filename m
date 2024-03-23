From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] _86Box: bring roms together
Date: Sat, 23 Mar 2024 17:34:56 +0000
Message-ID: <288072.rc1536666730@nixpkgs.nixlore.dev>
In-Reply-To: <288072.patch.f27f53853313@nixpkgs.nixlore.dev>
References: <288072@nixpkgs.nixlore.dev> <288072.patch.f27f53853313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288072#discussion_r1536666730
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/86box/default.nix b/pkgs/applications/emulators/86box/default.nix
> @@ -48,38 +49,47 @@ stdenv.mkDerivation rec {
>      ++ lib.optional (!enableDynarec) "-DDYNAREC=OFF"
>      ++ lib.optional (!unfreeEnableDiscord) "-DDISCORD=OFF";
>  
> -  postInstall = lib.optional stdenv.isLinux ''
> -    install -Dm644 -t $out/share/applications $src/src/unix/assets/net.86box.86Box.desktop
> +  postInstall =
> +    lib.optionalString stdenv.isLinux ''

Unnecessary indentation, that enlarges the diff.
