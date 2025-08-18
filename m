From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Add CPE fields to meta
Date: Mon, 18 Aug 2025 08:45:54 +0000
Message-ID: <409797.rc2281714821@nixpkgs.nixlore.dev>
In-Reply-To: <409797.rc2257911983@nixpkgs.nixlore.dev>
References: <409797@nixpkgs.nixlore.dev> <409797.rc2257911983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409797#discussion_r2281714821
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta.nix b/lib/meta.nix
> @@ -484,4 +489,226 @@ rec {
>      assert assertMsg (match ".*/.*" y == null)
>        "lib.meta.getExe': The second argument \"${y}\" is a nested path with a \"/\" character, but it should just be the name of the executable instead.";
>      "${getBin x}/bin/${y}";
> +
> +  /**
> +    `tryEval` version of [`lib.meta.cpeFullVersionWithVendor`](#function-library-lib.meta.cpeFullVersionWithVendor). Always returns `{success = true; value = cpeFullVersionWithVendor vendor version;}`, because cpeFullVersionWithVendor always succeeds.

Ok, inlined it in check-meta.nix.
