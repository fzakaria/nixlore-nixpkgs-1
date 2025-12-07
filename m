From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] azure-sdk-for-cpp: init at various versions
Date: Sun, 07 Dec 2025 17:13:12 +0000
Message-ID: <348202.rc2596453443@nixpkgs.nixlore.dev>
In-Reply-To: <348202.patch.651d15c226bd@nixpkgs.nixlore.dev>
References: <348202@nixpkgs.nixlore.dev> <348202.patch.651d15c226bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348202#discussion_r2596453443
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/core-amqp.nix b/pkgs/development/libraries/azure-sdk-for-cpp/core-amqp.nix
> @@ -0,0 +1,78 @@
> [...]
> +  cmakeFlags = [
> +    "-DBUILD_SHARED_LIBS=ON"
> +    "-DDISABLE_RUST_IN_BUILD=ON"
> +    "-DWARNINGS_AS_ERRORS=OFF"
> +  ];
> +
> +  postInstall = ''
> +    moveToOutput "share" $dev

This line also moves `share/azure-core-amqp-cpp/copyright` to `$dev`. If a dependent package's output content only references `azure-sdk-for-cpp.core-amqp.out` but not `azure-sdk-for-cpp.core-amqp.dev`, the `copyright` file won't be downloaded to the users' machine, which violates the MIT license this package is distributed under.

```suggestion
    moveToOutput "share" "$dev"
    moveToOutput "share/azure-core-amqp-cpp/copyright" "$out"
```
