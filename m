From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mobilizon: update nginx config, mobilizon: fix media proxy
Date: Sun, 16 Feb 2025 15:00:22 +0000
Message-ID: <374273.rc1957346348@nixpkgs.nixlore.dev>
In-Reply-To: <374273.rc1957345140@nixpkgs.nixlore.dev>
References: <374273@nixpkgs.nixlore.dev> <374273.rc1957345140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374273#discussion_r1957346348
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mobilizon/default.nix b/pkgs/servers/mobilizon/default.nix
> @@ -19,10 +19,19 @@ in
> [...]
> +    ./0001-fix-version.patch
> +    # Mobilizon uses chunked Transfer-Encoding for the media proxy but also
> +    # sets the Content-Length header. This is a HTTP/1.1 protocol violation
> +    # and results in nginx >=1.24 rejecting the response with this error:
> +    # 'upstream sent "Content-Length" and "Transfer-Encoding" headers at the same
> +    # time while reading response header from upstream'
> +    # Upstream PR: https://framagit.org/framasoft/mobilizon/-/merge_requests/1604
> +    ./0002-fix-media-proxy.patch

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#vendoring-patches

> In the following cases, a `.patch` file _should_ be added to Nixpkgs repository, instead of retrieved:
> 
> - solves problems unique to packaging in Nixpkgs
> - **is already proposed upstream but not merged yet**
> - cannot be fetched easily
> - has a high chance to disappear in the future due to unstable or unreliable URLs
