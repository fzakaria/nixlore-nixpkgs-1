From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/h2o: ACME support + fixups; h2o: add passthru.tests
Date: Fri, 21 Feb 2025 14:40:26 +0000
Message-ID: <383282.rc1965590378@nixpkgs.nixlore.dev>
In-Reply-To: <383282.patch.093d5cfaea4b@nixpkgs.nixlore.dev>
References: <383282@nixpkgs.nixlore.dev> <383282.patch.093d5cfaea4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383282#discussion_r1965590378
X-GitHub-Login: jfly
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

uber nit, feel free to ignore: I see we check if things are inside of these lists below. Perhaps consider making these attrsets instead so we can do a constant time lookup?
