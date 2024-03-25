From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: improvements and overrideSDK rewrite
Date: Mon, 25 Mar 2024 19:27:10 +0000
Message-ID: <287609.rc1538127354@nixpkgs.nixlore.dev>
In-Reply-To: <287609.rc1538081666@nixpkgs.nixlore.dev>
References: <287609@nixpkgs.nixlore.dev> <287609.rc1538081666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287609#discussion_r1538127354
X-GitHub-Login: toonn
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

No, the current way is fine. I just wasn't certain the attributes were exclusive.
