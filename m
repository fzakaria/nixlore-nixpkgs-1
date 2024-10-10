From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] swift: fix build with the new SDK pattern
Date: Thu, 10 Oct 2024 17:12:32 +0000
Message-ID: <346947.rc1795824526@nixpkgs.nixlore.dev>
In-Reply-To: <346947.patch.127965476588@nixpkgs.nixlore.dev>
References: <346947@nixpkgs.nixlore.dev> <346947.patch.127965476588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346947#discussion_r1795824526
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/default.nix b/pkgs/development/compilers/swift/default.nix
> @@ -15,7 +16,9 @@ let
>      callPackage = newScope self;
>  
>      # Current versions of Swift on Darwin require macOS SDK 10.15 at least.
> -    # Re-export this so we can rely on the minimum Swift SDK elsewhere.
> +    # The Swift compiler propagates the 10.15 SDK and deployment target.
> +    # Packages that need a newer version can add it to their build inputs
> +    # to use it (as normal).
>      apple_sdk = pkgs.darwin.apple_sdk_11_0;

Comment is inconsistent with the code (I guess the conditional got dropped at some point?).
