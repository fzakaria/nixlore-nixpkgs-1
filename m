From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] azure-sdk-for-cpp: init at various versions
Date: Sun, 07 Dec 2025 15:30:41 +0000
Message-ID: <348202.rc2596386693@nixpkgs.nixlore.dev>
In-Reply-To: <348202.patch.651d15c226bd@nixpkgs.nixlore.dev>
References: <348202@nixpkgs.nixlore.dev> <348202.patch.651d15c226bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348202#discussion_r2596386693
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/core-amqp.nix b/pkgs/development/libraries/azure-sdk-for-cpp/core-amqp.nix
> @@ -0,0 +1,78 @@
> [...]
> +    core
> +    c-shared-utility
> +    macro-utils-c
> +    umock-c
> +  ];
> +
> +  env = {
> +    AZURE_SDK_DISABLE_AUTO_VCPKG = 1;

(Not a blocker.)

Is the opposite `AZURE_SDK_DISABLE_AUTO_VCPKG=0` or `AZURE_SDK_DISABLE_AUTO_VCPKG=`? If the latter, consider

```nix
{
  env = {
    AZURE_SDK_DISABLE_AUTO_VCPKG = true;
  };
}
```
