From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomanagedocker: 1.4 -> 1.5
Date: Fri, 10 Jan 2025 07:28:53 +0000
Message-ID: <367842.rc1909935653@nixpkgs.nixlore.dev>
In-Reply-To: <367842.patch.74f9eb59cc0f@nixpkgs.nixlore.dev>
References: <367842@nixpkgs.nixlore.dev> <367842.patch.74f9eb59cc0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367842#discussion_r1909935653
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gomanagedocker/package.nix b/pkgs/by-name/go/gomanagedocker/package.nix
> @@ -17,20 +20,31 @@ buildGoModule {
> [...]
>  
>    buildInputs =
> -    lib.optionals stdenv.hostPlatform.isDarwin [ darwin.apple_sdk.frameworks.Cocoa ]
> +    [
> +      gpgme
> +      btrfs-progs
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.apple_sdk.frameworks.Cocoa ]

```suggestion
```
This is not needed anymore, you can get rid of it.
