From: "katrinafyi" <katrinafyi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] retdec: 3.2 -> 5.0
Date: Mon, 01 Apr 2024 01:53:39 +0000
Message-ID: <285950.rc1545890605@nixpkgs.nixlore.dev>
In-Reply-To: <285950.rc1545885560@nixpkgs.nixlore.dev>
References: <285950@nixpkgs.nixlore.dev> <285950.rc1545885560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285950#discussion_r1545890605
X-GitHub-Login: katrinafyi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/retdec/default.nix b/pkgs/development/tools/analysis/retdec/default.nix
> @@ -159,64 +160,66 @@ in stdenv.mkDerivation rec {
> [...]
> +        --replace-fail '$'{GMOCK_MAIN_LIB} "GTest::gmock_main"
> +
> +      # without git history, there is no chance these tests will pass.
> +      substituteInPlace tests/utils/version_tests.cpp \
> +        --replace-quiet VersionTests DISABLED_VersionTests
> +
> +      substituteInPlace scripts/retdec-utils.py \
> +        --replace-warn /usr/bin/time ${time} \

Not really, and it would be good to fail more obviously here. I have an open PR for this package (#293962) and I can make the changes there.
