From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflows/labels: various fixes
Date: Fri, 20 Jun 2025 19:56:53 +0000
Message-ID: <418504.rc2159587708@nixpkgs.nixlore.dev>
In-Reply-To: <418504.patch.19ce5d94bc2b@nixpkgs.nixlore.dev>
References: <418504@nixpkgs.nixlore.dev> <418504.patch.19ce5d94bc2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418504#discussion_r2159587708
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/default.nix b/ci/eval/compare/default.nix
> @@ -100,7 +100,7 @@ let
>            (getLabels rebuildCountByKernel)
>            # Adds "10.rebuild-*-stdenv" label if the "stdenv" attribute was changed
>            ++ lib.mapAttrsToList (kernel: _: "10.rebuild-${kernel}-stdenv") (
> -            lib.filterAttrs (_: kernelRebuilds: kernelRebuilds ? "stdenv") rebuildsByKernel
> +            lib.filterAttrs (_: kernelRebuilds: lib.elem "stdenv" kernelRebuilds) rebuildsByKernel

Can be simplified:

```suggestion
            lib.filterAttrs (_: lib.elem "stdenv") rebuildsByKernel
```

Also, re the commit message:

> According to the lengthy comment at the top of the file, those
`kernelRebuilds` are a list, not an attrset

Should we mention that `rebuildsByKernel` comes from [`groupByKernel`](https://github.com/NixOS/nixpkgs/blob/4d2cb81b48fb3c9d5d960b0699c5a8898020582d/ci/eval/compare/utils.nix#L124-L140), or is that irrelevant?
