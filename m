From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] azure-sdk-for-cpp: init at various versions
Date: Sun, 07 Dec 2025 22:28:13 +0000
Message-ID: <348202.rc2596654748@nixpkgs.nixlore.dev>
In-Reply-To: <348202.patch.651d15c226bd@nixpkgs.nixlore.dev>
References: <348202@nixpkgs.nixlore.dev> <348202.patch.651d15c226bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348202#discussion_r2596654748
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/core-amqp.nix b/pkgs/development/libraries/azure-sdk-for-cpp/core-amqp.nix
> @@ -0,0 +1,80 @@
> [...]
> +    "-DBUILD_SHARED_LIBS=ON"
> +    "-DDISABLE_RUST_IN_BUILD=ON"
> +    "-DWARNINGS_AS_ERRORS=OFF"
> +  ];
> +
> +  postInstall = ''
> +    moveToOutput "share" "$dev"
> +    moveToOutput "share/azure-core-amqp-cpp/copyright" "$out"

```suggestion
    moveToOutput "share/$(basename "$sourceRoot")-cpp/copyright" "$out"
```
