From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: improvements and overrideSDK rewrite
Date: Mon, 25 Mar 2024 19:15:26 +0000
Message-ID: <287609.rc1538113853@nixpkgs.nixlore.dev>
In-Reply-To: <287609.rc1538081666@nixpkgs.nixlore.dev>
References: <287609@nixpkgs.nixlore.dev> <287609.rc1538081666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287609#discussion_r1538113853
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/override-sdk.nix b/pkgs/stdenv/darwin/override-sdk.nix
> @@ -0,0 +1,412 @@
> [...]
> +                  }
> +                ];
> +          };
> +        in
> +        lib.pipe sdkPackages [
> +          (lib.filter (attrs: attrs ? replacement))
> +          (map (
> +            { key, replacement }:

The sets here only have two keys: `key` and one of `pkgs, `replacement`, or `replacementList`. It’s not an issue because the filter should remove those other two. If one of those creeps in, it’s an error, and evaluation should fail. The only reason for the remapping is make everything conform to `listToAttrs`.

One possibility is defining `name` as an alias for `key` and rename `replacement` to `value`. That should let me drop the remapping step. Would that be better?
