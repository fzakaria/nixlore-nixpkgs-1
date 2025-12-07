From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] azure-sdk-for-cpp: init at various versions
Date: Sun, 07 Dec 2025 18:33:20 +0000
Message-ID: <348202.rc2596506025@nixpkgs.nixlore.dev>
In-Reply-To: <348202.rc2596372225@nixpkgs.nixlore.dev>
References: <348202@nixpkgs.nixlore.dev> <348202.rc2596372225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348202#discussion_r2596506025
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/default.nix b/pkgs/development/libraries/azure-sdk-for-cpp/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +        license = lib.licenses.mit;
> +        maintainers = [ lib.maintainers.tobim ];
> +        platforms = lib.platforms.all;
> +      };
> +    }
> +    // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
> +      inherit apple-sdk;
> +    }

I mean, the package definition expects the `apple-sdk` *input attribute* no matter what the host platform is, and `callPackage` will always find one to fill in. `callPackage` currently takes the inherited `self.apple-sdk` if available and falls back to `pkgs.apple-sdk` if not.

You said in the implementation comment that the inheritance is to facilitate dependency overriding. As `self.apple-sdk` is conditionally provided, users wilk have to check its availability when calling `overrideScope`. We can eliminate such complexity by inheriting `apple-sdk` unconditionally.
