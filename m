From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] androidenv: simplify updating, track latest, and recurseIntoAttrs all packages
Date: Sun, 23 Feb 2025 08:25:57 +0000
Message-ID: <379534.c2676704327@nixpkgs.nixlore.dev>
In-Reply-To: <379534@nixpkgs.nixlore.dev>
References: <379534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379534#issuecomment-2676704327
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the eval warnings on aarch64-linux and other unsupported platforms by:

- pushing them into the package build step as errors
- omitting them from the Android composition if includeNDK/includeEmulator/etc are set to "if-supported" or null, so you can still have an Android composition with the SDKs if you want
- writing tests that are aware of which platforms things should work on

Checked on the aarch64 Linux and Darwin community builders, as well as my x86_64-linux.

Now we can do:

`NIXPKGS_ACCEPT_ANDROID_SDK_LICENSE=1 NIXPKGS_ALLOW_UNFREE=1 nix-build -A androidenv.androidPkgs.androidsdk`
`NIXPKGS_ACCEPT_ANDROID_SDK_LICENSE=1 NIXPKGS_ALLOW_UNFREE=1 nix-build -A androidenv.test-suite`
