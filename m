From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: fix darwin to linux cross-compilation
Date: Sat, 12 Oct 2024 16:45:20 +0000
Message-ID: <348010.rc1797730442@nixpkgs.nixlore.dev>
In-Reply-To: <348010.patch.9dab1c76b5cc@nixpkgs.nixlore.dev>
References: <348010@nixpkgs.nixlore.dev> <348010.patch.9dab1c76b5cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348010#discussion_r1797730442
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
> @@ -130,8 +131,7 @@ stdenv.mkDerivation (finalAttrs: {
>    # acceptable version.
>    #
>    # See https://github.com/Homebrew/homebrew-core/commit/dfa3ccf1e7d3901e371b5140b935839ba9d8b706
> -  ++ lib.optional stdenv.hostPlatform.isDarwin "TKFRAMEWORK=/nonexistent"
> -  ++ lib.optional (stdenv.hostPlatform.isFreeBSD && stdenv.hostPlatform != stdenv.buildPlatform) "uname_S=FreeBSD";

No longer necessary.
