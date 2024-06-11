From: "jkachmar" <jkachmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: 1.16.3 -> 1.18.0
Date: Tue, 11 Jun 2024 21:17:10 +0000
Message-ID: <319137.rc1635490722@nixpkgs.nixlore.dev>
In-Reply-To: <319137@nixpkgs.nixlore.dev>
References: <319137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319137#discussion_r1635490722
X-GitHub-Login: jkachmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -59,30 +62,36 @@ let
> [...]
> +    src = "${pytorch_cpuinfo}/deps/clog";
> +
> +    nativeBuildInputs = [ cmake gbenchmark gtest ];
> +    cmakeFlags = [
> +      "-DUSE_SYSTEM_GOOGLEBENCHMARK=ON"
> +      "-DUSE_SYSTEM_GOOGLETEST=ON"
> +      "-DUSE_SYSTEM_LIBS=ON"
> +    ];

probably cleaner to factor out `pytorch_cpuinfo` rev & share that between the source & the `clog` version string.

also even though `pytorch_clog` doesn't seem to use `gbenchmark` it'll fail without `-DUSE_SYSTEM_GOOGLEBENCHMARK=ON` so we have to leave it there
