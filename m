From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: re-implement compare in nix
Date: Sun, 08 Dec 2024 09:24:59 +0000
Message-ID: <362844.rc1874718146@nixpkgs.nixlore.dev>
In-Reply-To: <362844.rc1874629712@nixpkgs.nixlore.dev>
References: <362844@nixpkgs.nixlore.dev> <362844.rc1874629712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362844#discussion_r1874718146
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/default.nix b/ci/eval/compare/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  beforeAttrs = getAttrs beforeResultDir;
> +  afterAttrs = getAttrs afterResultDir;
> +
> +  diffAttrs = diff beforeAttrs afterAttrs;
> +
> +  changed-paths =
> +    let
> +      rebuilds = lib.unique (diffAttrs.added ++ diffAttrs.changed);

I used https://github.com/NixOS/nixpkgs/pull/355616/files#diff-747a1e19dd64dc3c078800ad4bbcc30f4368af5c562960ac2437049684b694dbR1831 and it seems to work fine.
