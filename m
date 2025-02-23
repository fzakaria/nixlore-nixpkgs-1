From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libjaylink: Rework package and init module
Date: Sun, 23 Feb 2025 01:20:14 +0000
Message-ID: <383510.rc1966643632@nixpkgs.nixlore.dev>
In-Reply-To: <383510.rc1964964253@nixpkgs.nixlore.dev>
References: <383510@nixpkgs.nixlore.dev> <383510.rc1964964253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383510#discussion_r1966643632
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

> Why isn't upstream allowing read-perms then? They must have thought about what perms to set?

Well, I don't know. Many times there isn't a specific reason for something.

> What are the (kernel) default perms, if not using any of those udev rules? Isn't 660 already adding perms? Or is upstream actively removing read-only perms?

AFAICT, kernel defaults are 664 but maybe the default differs per distro. Not sure about that.

Howver, I don't have a hard opinion on this and I'm not sticking to 664. So I've removed the change.
