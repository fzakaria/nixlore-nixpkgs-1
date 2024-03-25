From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sage: fix dependencies on Darwin/Clang16
Date: Mon, 25 Mar 2024 16:13:07 +0000
Message-ID: <298957.rc1537855185@nixpkgs.nixlore.dev>
In-Reply-To: <298957.patch.56ceb0cc7d7f@nixpkgs.nixlore.dev>
References: <298957@nixpkgs.nixlore.dev> <298957.patch.56ceb0cc7d7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298957#discussion_r1537855185
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/singular/default.nix b/pkgs/applications/science/math/singular/default.nix
> @@ -13,12 +13,9 @@
> [...]
> -# upstream generates docs with texinfo 4. later versions of texinfo
> -# use letters instead of numbers for post-appendix chapters, and we
> -# want it to match the upstream format because sage depends on it.
> -, texinfo4
> +, texinfo
>  , texliveSmall
> -, enableDocs ? true
> +, enableDocs ? !stdenv.isDarwin

Ideally this would be kept as `true` if [the gfan patch I suggested in the other PR](https://github.com/NixOS/nixpkgs/pull/264126#issuecomment-2017885064) works, since Sage tests require the Singular documentation. But this can be done in a follow-up or in #264126.
