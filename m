From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs*: fix test failure on darwin on latest MacOS 15.4
Date: Tue, 08 Apr 2025 09:51:11 +0000
Message-ID: <396958.rc2032826970@nixpkgs.nixlore.dev>
In-Reply-To: <396958.patch.9674c1f688d1@nixpkgs.nixlore.dev>
References: <396958@nixpkgs.nixlore.dev> <396958.patch.9674c1f688d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396958#discussion_r2032826970
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/v18.nix b/pkgs/development/web/nodejs/v18.nix
> @@ -23,59 +24,68 @@ buildNodejs {
> [...]
> +      })
> +    ]
> +    ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
> +      # fix test failure on macos 15.4
> +      (fetchpatch2 {
> +        url = "https://github.com/nodejs/node/commit/33f6e1ea296cd20366ab94e666b03899a081af94.patch?full_index=1";
> +        hash = "sha256-aVBMcQlhQeviUQpMIfC988jjDB2BgYzlMYsq+w16mzU=";
> +      })

IMO we should apply the patch on all platforms, minimizing the diff will minimize the risk of conflicts between `staging` and `master`, and in general it makes maintaining easier if all platforms deal with the same source files
