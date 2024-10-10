From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] swift: fix build with the new SDK pattern
Date: Thu, 10 Oct 2024 21:23:25 +0000
Message-ID: <346947.rc1796115429@nixpkgs.nixlore.dev>
In-Reply-To: <346947.rc1795802884@nixpkgs.nixlore.dev>
References: <346947@nixpkgs.nixlore.dev> <346947.rc1795802884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346947#discussion_r1796115429
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/compiler/default.nix b/pkgs/development/compilers/swift/compiler/default.nix
> @@ -30,38 +30,29 @@
> [...]
>  let
> +  apple-sdk_swift = apple-sdk_13; # Use the SDK that was available when Swift shipped.
> +
> +  deploymentVersion =
> +    if lib.versionOlder (targetPlatform.darwinMinVersion or "0") "10.15" then
> +      "10.15"
> +    else
> +      targetPlatform.darwinMinVersion;

It also defaults to 10.15 when building on Linux (or should).
