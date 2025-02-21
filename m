From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libjaylink: Rework package and init module
Date: Fri, 21 Feb 2025 16:51:18 +0000
Message-ID: <383510.rc1965870733@nixpkgs.nixlore.dev>
In-Reply-To: <383510.rc1964969370@nixpkgs.nixlore.dev>
References: <383510@nixpkgs.nixlore.dev> <383510.rc1964969370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383510#discussion_r1965870733
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libjaylink/package.nix b/pkgs/by-name/li/libjaylink/package.nix
> @@ -37,7 +38,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    postInstall = ''
> -    install -Dm644 contrib/60-libjaylink.rules $out/lib/udev/rules.d/60-libjaylink.rules
> +    install -Dm644 ../contrib/60-libjaylink.rules $out/lib/udev/rules.d/60-libjaylink.rules

Right, that's because of the switch to Meson.
