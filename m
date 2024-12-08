From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: re-implement compare in nix
Date: Sun, 08 Dec 2024 07:00:30 +0000
Message-ID: <362844.rc1874629712@nixpkgs.nixlore.dev>
In-Reply-To: <362844.patch.f94b4bd94574@nixpkgs.nixlore.dev>
References: <362844@nixpkgs.nixlore.dev> <362844.patch.f94b4bd94574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362844#discussion_r1874629712
X-GitHub-Login: Mic92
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

Some trick with unique can be applied here.
