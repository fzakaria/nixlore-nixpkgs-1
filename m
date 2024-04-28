From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_miniz:_2.2.0_=E2=86=92_3.0.2?=
Date: Sun, 28 Apr 2024 11:14:52 +0000
Message-ID: <307371.rc1582086844@nixpkgs.nixlore.dev>
In-Reply-To: <307371.rc1582000888@nixpkgs.nixlore.dev>
References: <307371@nixpkgs.nixlore.dev> <307371.rc1582000888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307371#discussion_r1582086844
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/miniz/default.nix b/pkgs/development/libraries/miniz/default.nix
> @@ -1,29 +1,40 @@
> [...]
> +  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
> +
>    meta = with lib; {
>      description = "Single C source file zlib-replacement library";
>      homepage = "https://github.com/richgel999/miniz";
>      license = licenses.mit;
>      maintainers = with maintainers; [ astro ];
>      platforms = platforms.unix;

I replied to that more-general question [on the documentation issue](https://github.com/NixOS/nixpkgs/issues/292468#issuecomment-2081437395).

TL;DR: This is a non-issue in derivations that do not use `rec`, especially when narrowly scoped (here, on the `meta` attribute only)
Style guides and tools tracking potentially-problematic uses of that pattern should take that into account, rather that take the heavy-handed approach of removing all uses of `with` (and making ergonomics worse for all nixpkgs contributors)
