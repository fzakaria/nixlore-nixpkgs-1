From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] netbird: unbreak `netbird-ui` build
Date: Wed, 19 Mar 2025 08:30:46 +0000
Message-ID: <390989.rc2002734964@nixpkgs.nixlore.dev>
In-Reply-To: <390989.patch.cfef6f9cdfb8@nixpkgs.nixlore.dev>
References: <390989@nixpkgs.nixlore.dev> <390989.patch.cfef6f9cdfb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390989#discussion_r2002734964
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netbird/package.nix b/pkgs/by-name/ne/netbird/package.nix
> @@ -0,0 +1,131 @@
> [...]
> +    ]
> +    ++ lib.optionals (stdenv.hostPlatform.isDarwin && ui) [
> +      darwin.apple_sdk.frameworks.Cocoa
> +      darwin.apple_sdk.frameworks.IOKit
> +      darwin.apple_sdk.frameworks.Kernel
> +      darwin.apple_sdk.frameworks.UserNotifications
> +      darwin.apple_sdk.frameworks.WebKit
> +    ];

These can be omitted as they are automatically provided by `stdenv`.
