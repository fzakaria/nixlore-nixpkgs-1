From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 11:45:28 +0000
Message-ID: <346043.rc1786083108@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.8f8e240965a7@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.8f8e240965a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786083108
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/mkAppleDerivation.nix b/pkgs/os-specific/darwin/apple-source-releases/mkAppleDerivation.nix
> @@ -0,0 +1,90 @@
> [...]
> +        mesonFiles = lib.filter (hasBasenamePrefix "meson") files;
> +        meson' =
> +          if super.releaseName == "bootstrap_cmds" then
> +            # bootstrap_cmds is used to build libkrb5, which is a transitive dependency of Meson due to OpenLDAP.
> +            # This causes an infinite recursion unless Meson’s tests are disabled.
> +            meson.overrideAttrs { doInstallCheck = false; }
> +          else
> +            meson;

Could this be handled in the `bootstrap_cmds` derivation itself (say, by overriding `meson` in the `callPackage` call)? I’d feel a bit more comfortable with that.
