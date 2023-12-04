From: "puetzk" <puetzk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtwebengine: replace targetPlatform with hostPlatform
Date: Mon, 04 Dec 2023 03:20:07 +0000
Message-ID: <267292.c1837776427@nixpkgs.nixlore.dev>
In-Reply-To: <267292@nixpkgs.nixlore.dev>
References: <267292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267292#issuecomment-1837776427
X-GitHub-Login: puetzk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also seems like https://github.com/NixOS/nixpkgs/blob/91ac57c627e3e0f0e446d06d42bb9c9a9e09733e/pkgs/development/libraries/qt-6/default.nix#L28-L31 is perhaps not using apple_sdk_11_0 as intended (or at least not as documented).

https://nixos.org/manual/nixpkgs/unstable/#sec-darwin says
> x86_64-darwin uses the 10.12 SDK by default, but some software is not compatible with that version of the SDK. In that case, the 11.0 SDK used by aarch64-darwin is available for use on x86_64-darwin. To use it, reference apple_sdk_11_0 instead of apple_sdk in your derivation and use pkgs.darwin.apple_sdk_11_0.callPackage instead of pkgs.callPackage. On Linux, this will have the same effect as pkgs.callPackage, so you can use pkgs.darwin.apple_sdk_11_0.callPackage regardless of platform.

So it seems like this perhaps should be using the whole `apple_sdk_11_0.callPackage` instead of its own callPackage with only the `stdenv` changes from 11.0, but all the other SDK packages left at 10.12?

I don't have any `x86_64-darwin` machine, though.
