From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 13:40:12 +0000
Message-ID: <346043.rc1786246409@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.826edbf7190c@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.826edbf7190c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786246409
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -108,7 +108,8 @@ let
>    coreutils_bin = optionalString (!nativeTools) (getBin coreutils);
>  
>    # See description in cc-wrapper.
> -  suffixSalt = replaceStrings ["-" "."] ["_" "_"] targetPlatform.config;
> +  suffixSalt = replaceStrings ["-" "."] ["_" "_"] targetPlatform.config
> +    + lib.optionalString (targetPlatform.isDarwin && targetPlatform.isStatic) "_static";

I wonder why this only affects Darwin?

In general I feel a bit uneasy about the attempt to turn Nixpkgs platforms into unique strings, since they have so many nuances that seem hard to represent in that manner. But I guess that’s a general problem right now rather than something this PR needs to fix.
