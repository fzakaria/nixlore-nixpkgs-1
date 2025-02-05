From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libjaylink: 0.3.1 -> 0.4
Date: Wed, 05 Feb 2025 21:22:50 +0000
Message-ID: <379195.rc1943679075@nixpkgs.nixlore.dev>
In-Reply-To: <379195.rc1942291771@nixpkgs.nixlore.dev>
References: <379195@nixpkgs.nixlore.dev> <379195.rc1942291771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379195#discussion_r1943679075
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libjaylink/package.nix b/pkgs/by-name/li/libjaylink/package.nix
> @@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    postInstall = ''
> -    install -Dm644 contrib/99-libjaylink.rules $out/lib/udev/rules.d/libjaylink.rules
> +    install -Dm644 contrib/60-libjaylink.rules $out/lib/udev/rules.d/libjaylink.rules

At some point I was told to do it that way, because NixOS wouldn't care about the ordering anyway. I can't remember the place anymore where we discussed this, but we did test that everything works.

However, this PR is just supposed to be a version bump and to enable automatic version updates. It doesn't apply any changes to the ordering. If it's an actual problem, then we should open a dedicated PR for that and discuss it there.
