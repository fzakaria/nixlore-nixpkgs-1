From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] swift: fix build with the new SDK pattern
Date: Thu, 10 Oct 2024 17:16:15 +0000
Message-ID: <346947.rc1795828432@nixpkgs.nixlore.dev>
In-Reply-To: <346947.rc1795803240@nixpkgs.nixlore.dev>
References: <346947@nixpkgs.nixlore.dev> <346947.rc1795803240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346947#discussion_r1795828432
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/compiler/default.nix b/pkgs/development/compilers/swift/compiler/default.nix
> @@ -30,38 +30,29 @@
> [...]
> -, MacOSX-SDK
> -, CLTools_Executables
> +, apple-sdk_13
> +, darwinMinVersionHook
>  }:
>  
>  let
> +  apple-sdk_swift = apple-sdk_13; # Use the SDK that was available when Swift shipped.

Others should work, but Swift whines when the SDK doesn’t match the one it was released with. This should give better errors by default and match upstream’s distribution.
