From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sage: fix dependencies on Darwin/Clang16
Date: Mon, 25 Mar 2024 18:57:45 +0000
Message-ID: <298957.rc1538089925@nixpkgs.nixlore.dev>
In-Reply-To: <298957.rc1537855185@nixpkgs.nixlore.dev>
References: <298957@nixpkgs.nixlore.dev> <298957.rc1537855185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298957#discussion_r1538089925
X-GitHub-Login: Feyorsh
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

Yes, I saw that this had been explicitly changed a few commits ago, but the issue is building the Singular docs fails *only when building Sage*. I agree that in the context of only this PR we could switch this back, but I believe this adds additional context ofborg can't provide (and, ideally, it will be fixed in https://github.com/NixOS/nixpkgs/pull/264126).
