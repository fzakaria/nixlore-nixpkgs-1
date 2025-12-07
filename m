From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] azure-sdk-for-cpp: init at various versions
Date: Sun, 07 Dec 2025 13:26:48 +0000
Message-ID: <348202.rc2596308589@nixpkgs.nixlore.dev>
In-Reply-To: <348202.patch.651d15c226bd@nixpkgs.nixlore.dev>
References: <348202@nixpkgs.nixlore.dev> <348202.patch.651d15c226bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348202#discussion_r2596308589
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/core-amqp.nix b/pkgs/development/libraries/azure-sdk-for-cpp/core-amqp.nix
> @@ -0,0 +1,78 @@
> [...]
> +  ];
> +
> +  propagatedBuildInputs = [
> +    core
> +    c-shared-utility
> +    macro-utils-c
> +    umock-c
> +  ];

`propagatedBuildInputs` should be avoided in most cases and should only be used to workaround build system's limitation.

A typical use case is when a package provides some CMake/pkg-config configuration which, when used by other packages, expects certain indirect dependencies to be present. Is that the reason why you are using it?

```suggestion
  buildInputs = [
    core
    c-shared-utility
    macro-utils-c
    umock-c
  ];
```
