From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 20:53:41 +0000
Message-ID: <346043.rc1786833281@nixpkgs.nixlore.dev>
In-Reply-To: <346043.rc1786085196@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.rc1786085196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786833281
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/mkAppleDerivation.nix b/pkgs/os-specific/darwin/apple-source-releases/mkAppleDerivation.nix
> @@ -0,0 +1,90 @@
> [...]
> +          if super.releaseName == "bootstrap_cmds" then
> +            # bootstrap_cmds is used to build libkrb5, which is a transitive dependency of Meson due to OpenLDAP.
> +            # This causes an infinite recursion unless Meson’s tests are disabled.
> +            meson.overrideAttrs { doInstallCheck = false; }
> +          else
> +            meson;
> +      in
> +      assert attrsFixed ? xcodeHash -> lib.length mesonFiles > 0;

Would a comment be a good compromise?
