From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-credential-keepassxc: fix build on darwin
Date: Sat, 18 May 2024 12:56:22 +0000
Message-ID: <312508.c2118817717@nixpkgs.nixlore.dev>
In-Reply-To: <312508@nixpkgs.nixlore.dev>
References: <312508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312508#issuecomment-2118817717
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still prefer `darwin.apple_sdk_11_0.callPackage` to `overrideSDK`, if possible, when it comes to Rust packages, as there's a systematic override of `rustPlatform` (and was implemented as follows because `rustPlatform.buildRustPackage.override` didn't work), but my preference will probably change one day.

https://github.com/NixOS/nixpkgs/blob/27851edc9dde0393e2275068365e6d0f5655bde4/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix#L119-L128
