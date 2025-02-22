From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/h2o: ACME support + fixups; h2o: add passthru.tests
Date: Sat, 22 Feb 2025 01:47:39 +0000
Message-ID: <383282.rc1966382969@nixpkgs.nixlore.dev>
In-Reply-To: <383282.rc1965590378@nixpkgs.nixlore.dev>
References: <383282@nixpkgs.nixlore.dev> <383282.rc1965590378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383282#discussion_r1966382969
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/h2o/default.nix b/nixos/modules/services/web-servers/h2o/default.nix
> @@ -20,60 +20,139 @@ let
> [...]
> +          else
> +            { independent = acc.independent ++ [ certName ]; }
> +        );
> +
> +      certNames' = lib.mapAttrs (_name: lib.lists.unique) (
> +        lib.lists.foldl partition {
> +          dependent = [ ];
> +          independent = [ ];

Seems like a micro-optimization to use `{ "example.com" = true; }` over `elem`… Ideally Nix would be a proper language and have a `set` type for these lookups to be very fast without attrset baggage (& eliminate the need to run `unique`). The Nginx & Caddy modules use `elem` but they also loop over these lists several more times than doing it in one `foldl`.
