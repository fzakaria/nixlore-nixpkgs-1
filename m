From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tectonic, biber-for-tectonic: wrap tectonic with biber-2.17, fix #88067
Date: Wed, 20 Dec 2023 12:13:13 +0000
Message-ID: <273740.rc1432640283@nixpkgs.nixlore.dev>
In-Reply-To: <273740.patch.04f1b554cede@nixpkgs.nixlore.dev>
References: <273740@nixpkgs.nixlore.dev> <273740.patch.04f1b554cede@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273740#discussion_r1432640283
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tectonic/wrapper.nix b/pkgs/tools/typesetting/tectonic/wrapper.nix
> @@ -0,0 +1,41 @@
> [...]
> +      https://github.com/tectonic-typesetting/tectonic/blob/master/crates/bundles/src/lib.rs
> +  */
> +  TECTONIC_WEB_BUNDLE_LOCKED = "https://data1.fullyjustified.net/tlextras-2022.0r0.tar";
> +
> +  passthru = {
> +    unwrapped = tectonic-unwrapped;
> +    biber = biber-for-tectonic;
> +    tests = callPackage ./tests.nix { };

You can use a pattern such as done in `gotify-server` for the tests etc.
