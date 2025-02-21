From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libjaylink: Rework package and init module
Date: Fri, 21 Feb 2025 23:05:14 +0000
Message-ID: <383510.rc1966304628@nixpkgs.nixlore.dev>
In-Reply-To: <383510.rc1964964253@nixpkgs.nixlore.dev>
References: <383510@nixpkgs.nixlore.dev> <383510.rc1964964253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383510#discussion_r1966304628
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libjaylink/package.nix b/pkgs/by-name/li/libjaylink/package.nix
> @@ -31,6 +31,9 @@ stdenv.mkDerivation rec {
>  
>      substituteInPlace contrib/60-libjaylink.rules \
>        --replace-fail 'GROUP="plugdev"' 'GROUP="jlink"'
> +
> +    substituteInPlace contrib/60-libjaylink.rules \
> +      --replace-fail 'MODE="660"' 'MODE="664"'

Honestly, no idea what else I should add to that. I don't see a reason to deny read access for non-members.
