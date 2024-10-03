From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 22:22:52 +0000
Message-ID: <346043.rc1786902657@nixpkgs.nixlore.dev>
In-Reply-To: <346043.rc1786246409@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.rc1786246409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786902657
X-GitHub-Login: reckenrode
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

It would affect other platforms if they had a special variable like `DEVELOPER_DIR` that could only resolve to one path, but only Darwin does that currently.
