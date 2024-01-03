From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tectonic, biber-for-tectonic: wrap tectonic with biber-2.17, fix #88067
Date: Wed, 03 Jan 2024 04:10:33 +0000
Message-ID: <273740.rc1440051692@nixpkgs.nixlore.dev>
In-Reply-To: <273740.rc1432638999@nixpkgs.nixlore.dev>
References: <273740@nixpkgs.nixlore.dev> <273740.rc1432638999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273740#discussion_r1440051692
X-GitHub-Login: bryango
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

I spent a night or two looking at the (sparsely documented) NixOS tests, and they are truly amazing beasts! However, it seems that although they do enjoy a network stack, they still do not have internet / "world wide web" access in a sandbox build. Fortunately, I do find out a way to achieve internet access: basically, we make the test as a "fetcher" like `fetchurl`. I have implemented this in #278410.
