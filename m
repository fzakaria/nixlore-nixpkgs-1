From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] azure-sdk-for-cpp: init at various versions
Date: Sun, 07 Dec 2025 18:08:58 +0000
Message-ID: <348202.rc2596487879@nixpkgs.nixlore.dev>
In-Reply-To: <348202.rc2596372225@nixpkgs.nixlore.dev>
References: <348202@nixpkgs.nixlore.dev> <348202.rc2596372225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348202#discussion_r2596487879
X-GitHub-Login: tobim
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

I think I don't understand this request. What dependent package definitions do you mean? The only one that uses it here is `c-shared-utility`, and that also checks `stdenv.hostPlatform.isDarwin`.
