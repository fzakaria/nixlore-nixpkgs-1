From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tectonic, biber-for-tectonic: wrap tectonic with biber-2.17, fix #88067
Date: Wed, 20 Dec 2023 12:11:53 +0000
Message-ID: <273740.rc1432638999@nixpkgs.nixlore.dev>
In-Reply-To: <273740.r1790767169@nixpkgs.nixlore.dev>
References: <273740@nixpkgs.nixlore.dev> <273740.r1790767169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273740#discussion_r1432638999
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tectonic/tests.nix b/pkgs/tools/typesetting/tectonic/tests.nix
> @@ -0,0 +1,66 @@
> [...]
> +  };
> +  testfiles = "${biber-dev-source}/testfiles";
> +
> +  notice = builtins.toFile "tectonic-offline-notice" ''
> +    # To fetch tectonic's web bundle, the tests require internet access,
> +    # which is not available in a build sandbox. To run the tests, try:
> +    # `nix-build --no-sandbox --attr tectonic.passthru.tests`
> +  '';

So this test is only meant for manual running? Not by Hydra? I don't think so. How about adding a VM based test? These can access the internet. See examples at `nixos/tests/all-tests.nix`.
