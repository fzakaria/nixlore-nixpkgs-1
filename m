From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 12:22:08 +0000
Message-ID: <346043.rc1786127628@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.556790248f75@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.556790248f75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786127628
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/common/add-core-symbolication.nix b/pkgs/by-name/ap/apple-sdk/common/add-core-symbolication.nix
> @@ -0,0 +1,51 @@
> [...]
> +    version = "0-unstable-2018-06-17";
> +
> +    src = fetchFromGitHub {
> +      repo = "CoreSymbolication";
> +      owner = "matthewbauer";
> +      rev = "24c87c23664b3ee05dc7a5a87d647ae476a680e4";
> +      hash = "sha256-PzvLq94eNhP0+rLwGMKcMzxuD6MlrNI7iT/eV0obtSE=";
> +    };

Are we always going to rely on these unmaintained, reverse‐engineered headers from a past Nixpkgs Darwin contributor, or is there a viable plan to drop them? The fact that we’re having to pile patches on top of this pile of unmaintained patches concerns me.
