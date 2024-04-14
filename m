From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxruntime: CUDA fixes
Date: Sun, 14 Apr 2024 21:37:08 +0000
Message-ID: <304069.rc1564937774@nixpkgs.nixlore.dev>
In-Reply-To: <304069.rc1564827845@nixpkgs.nixlore.dev>
References: <304069@nixpkgs.nixlore.dev> <304069.rc1564827845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304069#discussion_r1564937774
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -151,6 +150,7 @@ effectiveStdenv.mkDerivation rec {
>    ]);
>  
>    nativeCheckInputs = lib.optionals pythonSupport (with python3Packages; [
> +    gtest

> I've moved gtest back to its original place - it is only needed for the tests. 

Ugh there it goes again... so, why is it `nativeCheckInputs` and not `checkInputs`, and how does this work if we _hypothetically_ want to enable tests (using `hostPlatform.emulator`, presumably) in cross-compilation?
