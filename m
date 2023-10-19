From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS Integration Tests on macOS: Remove some obstacles (ulimit, requiredSystemFeatures)
Date: Thu, 19 Oct 2023 12:29:13 +0000
Message-ID: <261694.rc1365443955@nixpkgs.nixlore.dev>
In-Reply-To: <261694.patch.65b520171041@nixpkgs.nixlore.dev>
References: <261694@nixpkgs.nixlore.dev> <261694.patch.65b520171041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261694#discussion_r1365443955
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix
> @@ -97,17 +97,23 @@
> [...]
> -      inherit lib;
> -    };
> +    let
> +      toGuest = builtins.replaceStrings [ "darwin" ] [ "linux" ];
> +      guestPkgs =
> +        if (!pkgs.stdenv.hostPlatform.isDarwin)
> +          then pkgs
> +          else import pkgs.path { system = toGuest pkgs.system; };

Would be nice to have `pkgsLinux`, like we have `pkgsStatic` or `pkgsCross.<x>` (although this wouldn't be cross; just a related platform that's built natively)
