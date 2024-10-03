From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 12:37:54 +0000
Message-ID: <346043.rc1786148010@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.556790248f75@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.556790248f75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786148010
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/common/passthru-source-release-files.nix b/pkgs/by-name/ap/apple-sdk/common/passthru-source-release-files.nix
> @@ -0,0 +1,34 @@
> [...]
> +        owner = "apple-oss-distributions";
> +        repo = name;
> +        rev = lockinfo.rev or "${name}-${lockinfo.version}";
> +        inherit (lockinfo) hash;
> +      }
> +      // {
> +        inherit (lockinfo) version;
> +      };

Can we avoid this duplication? This repeats `overrides.nix` (and the `mkAppleDerivation` stuff has something very similar too).
