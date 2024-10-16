From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] koboldcpp: drop unused args, refactor darwin sdks
Date: Wed, 16 Oct 2024 19:14:26 +0000
Message-ID: <349052.c2417739679@nixpkgs.nixlore.dev>
In-Reply-To: <349052@nixpkgs.nixlore.dev>
References: <349052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349052#issuecomment-2417739679
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you wanted to do this on `staging-next` instead, you would leave `stdenv` alone, add `apple-sdk_12` (or whichever SDK is best‐supported) and `(darwinMinVersionHook "10.15")` to `buildInputs`, remove the `-F` lines (and perhaps the `-framework`s, if the upstream build system will detect them correctly with a normal `SDKROOT`), drop the AArch64 requirement from `metalSupport`, and remove all the framework dependencies.
