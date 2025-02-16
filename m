From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mobilizon: update nginx config, mobilizon: fix media proxy
Date: Sun, 16 Feb 2025 14:54:44 +0000
Message-ID: <374273.rc1957345140@nixpkgs.nixlore.dev>
In-Reply-To: <374273.patch.ee6d5667792f@nixpkgs.nixlore.dev>
References: <374273@nixpkgs.nixlore.dev> <374273.patch.ee6d5667792f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374273#discussion_r1957345140
X-GitHub-Login: erictapen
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

```suggestion
    # https://framagit.org/framasoft/mobilizon/-/merge_requests/1604
    (fetchpatch {
      url = "https://framagit.org/framasoft/mobilizon/-/commit/241d18273a5d534c5afe1c34f10f27910df99c51.patch";
      hash = lib.fakeHash;
    })
```
Could you remove the patch from tree then and fetch it?
