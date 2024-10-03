From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 23:26:38 +0000
Message-ID: <346043.rc1786937551@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.092b50a92c5b@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.092b50a92c5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786937551
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -542,119 +578,105 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
> [...]
> -        # Use libconvReal to break an infinite recursion. It will be dropped in the next stage.
> -        libiconv = super.libiconvReal;
> -
>          # Avoid pulling in a full python and its extra dependencies for the llvm/clang builds.
>          libxml2 = super.libxml2.override { pythonSupport = false; };
>  
> +        # Avoid pulling in openldap just to run Meson’s tests.
> +        meson = super.meson.overrideAttrs { doInstallCheck = false; };

Meson isn’t propagated in the final overlay, so the first thing using Meson outside the bootstrap that gets built will build Meson and run its tests.
