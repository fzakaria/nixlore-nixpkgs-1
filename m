From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: 4.2.13 -> 4.3.0
Date: Wed, 09 Oct 2024 04:51:24 +0000
Message-ID: <337545.rc1792836252@nixpkgs.nixlore.dev>
In-Reply-To: <337545.rc1792008989@nixpkgs.nixlore.dev>
References: <337545@nixpkgs.nixlore.dev> <337545.rc1792008989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337545#discussion_r1792836252
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/default.nix b/pkgs/servers/mastodon/default.nix
> @@ -28,12 +27,12 @@ stdenv.mkDerivation rec {
> [...]
> -      yarnLock = "${src}/yarn.lock";
> +    yarnOfflineCache = callPackage ./yarn.nix {
> +      inherit src;
>        hash = yarnHash;
>      };
>  
> -    nativeBuildInputs = [ fixup-yarn-lock nodejs-slim yarn mastodonGems mastodonGems.wrappedRuby brotli ];
> +    nativeBuildInputs = [ nodejs-slim yarn-berry mastodonGems mastodonGems.wrappedRuby brotli python3 ];

Can be seen with the additional parameter `--inline-builds`.
