From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Mon, 07 Oct 2024 17:22:17 +0000
Message-ID: <346043.c2397488465@nixpkgs.nixlore.dev>
In-Reply-To: <346043@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#issuecomment-2397488465
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres My `mpv` diff was slightly wrong: since it uses a strange non‐standard `overrideSDK` currently, it also wants `(darwinMinVersionHook "11.0")` in `buildInputs` to match that. However, as you can see, almost the entirety of the Darwin‐specific administrivia is gone from the derivation, and even the minimum version hook will be unnecessary by 25.05 due to the [global bump of the minimum supported macOS version](https://github.com/NixOS/nixpkgs/pull/338695). Most packages with good upstream build systems will require no special handling to build on Darwin (save perhaps for conditionalizing unnecessary dependencies like X11 libraries), and the ones that do will mostly just require a versioned SDK package and perhaps a minimum version hook.
