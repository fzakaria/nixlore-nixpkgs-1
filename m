From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: 18.2.0 -> 18.3.0
Date: Wed, 12 Jun 2024 08:32:41 +0000
Message-ID: <319039.rc1636047654@nixpkgs.nixlore.dev>
In-Reply-To: <319039.patch.b79dc362ea62@nixpkgs.nixlore.dev>
References: <319039@nixpkgs.nixlore.dev> <319039.patch.b79dc362ea62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319039#discussion_r1636047654
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atuin/package.nix b/pkgs/by-name/at/atuin/package.nix
> @@ -4,43 +4,51 @@
> [...]
>      libiconv
>      darwin.apple_sdk_11_0.frameworks.AppKit
>      darwin.apple_sdk_11_0.frameworks.Security
>      darwin.apple_sdk_11_0.frameworks.SystemConfiguration
>    ];
>  
> +  preBuild = ''
> +    export PROTOC=${protobuf}/bin/protoc

This should probably be buildPackages.protobuf or cross won't work
