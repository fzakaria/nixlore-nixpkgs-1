From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tectonic: add online passthru.tests.biber-compatibility
Date: Wed, 03 Jan 2024 05:37:18 +0000
Message-ID: <278410.rc1440090388@nixpkgs.nixlore.dev>
In-Reply-To: <278410.patch.58627fadbad2@nixpkgs.nixlore.dev>
References: <278410@nixpkgs.nixlore.dev> <278410.patch.58627fadbad2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278410#discussion_r1440090388
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tectonic/tests.nix b/pkgs/tools/typesetting/tectonic/tests.nix
> @@ -0,0 +1,88 @@
> [...]
> +    /*
> +      Introduce dependence on `tectonic` in the test package name.
> +      Note that adding `tectonic` to `buildInputs` is not enough to trigger
> +      rebuilds for a fixed-output derivation. One must update its name or
> +      output hash to induce a rebuild. This behavior is exactly the same as a
> +      standard nixpkgs "fetcher" such as `fetchurl`.
> +    */
> +    "test-${lib.removePrefix "${builtins.storeDir}/" tectonic.outPath}-${name}"

Currently, the test depends on tectonic's output hash. If this is too much, I can make it depend only on tectonic's version. That will make it rebuild much less often, relieving stress on hydra & upstream, but also rendering the test less useful.
