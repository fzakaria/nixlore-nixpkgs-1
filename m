From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dotnet: infrastructure updates
Date: Wed, 04 Dec 2024 20:26:37 +0000
Message-ID: <361563.rc1870237068@nixpkgs.nixlore.dev>
In-Reply-To: <361563.rc1870189599@nixpkgs.nixlore.dev>
References: <361563@nixpkgs.nixlore.dev> <361563.rc1870189599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361563#discussion_r1870237068
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fs/fsautocomplete/package.nix b/pkgs/by-name/fs/fsautocomplete/package.nix
> @@ -36,11 +36,10 @@ buildDotnetModule (finalAttrs: rec {
> [...]
> -      sdk_6_0
> -      sdk_7_0
> -      sdk_8_0
> -    ];
> +    sdk_8_0
> +    // {
> +      inherit (sdk_6_0) packages targetPackages;
> +    };

The idea is that we don't actually need more than one SDK, but we do need the targeting packages.  This breaks the dependencies on the insecure packages.

It does feel messy.  I started working on a bigger overhaul of how nuget packages are referenced, but it's not close to being ready.
