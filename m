From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twitch-tui: adopt, move to by-name, modernize
Date: Sun, 27 Apr 2025 17:01:28 +0000
Message-ID: <402310.rc2062678072@nixpkgs.nixlore.dev>
In-Reply-To: <402310.patch.8db91291321b@nixpkgs.nixlore.dev>
References: <402310@nixpkgs.nixlore.dev> <402310.patch.8db91291321b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402310#discussion_r2062678072
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tw/twitch-tui/package.nix b/pkgs/by-name/tw/twitch-tui/package.nix
> @@ -32,18 +30,21 @@ rustPlatform.buildRustPackage rec {
> [...]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin (
> +      with darwin.apple_sdk_11_0.frameworks;
> +      [
> +        CoreServices
> +        Security
> +        SystemConfiguration
> +      ]
> +    );

https://nixos.org/manual/nixpkgs/unstable/#sec-darwin-legacy-frameworks
> You may see references to darwin.apple_sdk.frameworks. This is the legacy SDK pattern, and it is being phased out. All packages in darwin.apple_sdk, darwin.apple_sdk_11_0, and darwin.apple_sdk_12_3 are stubs that do nothing. If your derivation references them, you can delete them. The default SDK should be enough to build your package.
```suggestion
```
