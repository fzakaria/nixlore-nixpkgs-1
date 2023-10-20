From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS Integration Tests on macOS: Remove some obstacles (ulimit, requiredSystemFeatures)
Date: Fri, 20 Oct 2023 12:44:41 +0000
Message-ID: <261694.rc1366925667@nixpkgs.nixlore.dev>
In-Reply-To: <261694.rc1365443955@nixpkgs.nixlore.dev>
References: <261694@nixpkgs.nixlore.dev> <261694.rc1365443955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261694#discussion_r1366925667
X-GitHub-Login: tfc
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

True. Although this would blow up this PR... can we discuss this offline after this PR how to improve it?
