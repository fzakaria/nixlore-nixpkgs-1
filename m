From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] telegram-desktop: port derivation improvements from kotatogram-desktop
Date: Thu, 31 Oct 2024 19:30:39 +0000
Message-ID: <352359.rc1825068125@nixpkgs.nixlore.dev>
In-Reply-To: <352359.rc1825061836@nixpkgs.nixlore.dev>
References: <352359@nixpkgs.nixlore.dev> <352359.rc1825061836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352359#discussion_r1825068125
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/with-webkit.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/with-webkit.nix
> @@ -0,0 +1,28 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "${telegram-desktop.pname}-with-webkit";
> +  version = telegram-desktop.version;
> +  nativeBuildInputs = [ makeWrapper ];
> +  dontUnpack = true;
> +  installPhase = ''
> +    mkdir -p $out
> +    cp -r ${telegram-desktop}/share $out

The idea is that you just specify `telegram-desktop-with-webkit` in systemPackages or wherever and get the shortcut in application menu just like if you specify `telegram-desktop`.
