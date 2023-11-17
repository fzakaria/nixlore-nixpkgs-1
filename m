From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freshBootstrapTools: Overlay the package set with the desired LLVM
Date: Fri, 17 Nov 2023 08:48:11 +0000
Message-ID: <267058.rc1396878542@nixpkgs.nixlore.dev>
In-Reply-To: <267058.rc1390620173@nixpkgs.nixlore.dev>
References: <267058@nixpkgs.nixlore.dev> <267058.rc1390620173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267058#discussion_r1396878542
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/make-bootstrap-tools.nix b/pkgs/stdenv/darwin/make-bootstrap-tools.nix
> @@ -1,5 +1,8 @@
>  { pkgspath ? ../../.., test-pkgspath ? pkgspath
>  , localSystem ? { system = builtins.currentSystem; }
> +# Specify the desired LLVM version in an overlay to avoid the use of
> +# mismatching versions.

Thanks for the great explanation, @toonn!

I mostly wanted to have something in the code to explain this, so I copied your explanation into a comment in 985ff1cb889d5a438c6812ed827f375c1ee92b99 and appended it to this PR.  Hope that is okay.
