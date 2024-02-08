From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.{jax,jaxlib,jaxlib-bin}: 0.4.23 -> 0.4.24
Date: Thu, 08 Feb 2024 13:49:00 +0000
Message-ID: <286948.rc1483004965@nixpkgs.nixlore.dev>
In-Reply-To: <286948.rc1482961160@nixpkgs.nixlore.dev>
References: <286948@nixpkgs.nixlore.dev> <286948.rc1482961160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286948#discussion_r1483004965
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix
> @@ -89,6 +89,8 @@ buildPythonPackage rec {
>      "testKde3"
>      "testKde5"
>      "testKde6"
> +    # Invokes python manually in a subprocess, which does not have the correct dependencies

It fails at importing `jaxlib.version` if I remember well.
Basically, I was able to succesfully execute the test artificially in `preCheck`. But the exact same snippet was failing in `pytest` when using `subprocess`.
