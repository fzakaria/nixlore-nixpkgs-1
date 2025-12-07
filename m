From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] azure-sdk-for-cpp: init at various versions
Date: Sun, 07 Dec 2025 18:24:14 +0000
Message-ID: <348202.rc2596500951@nixpkgs.nixlore.dev>
In-Reply-To: <348202.rc2596386693@nixpkgs.nixlore.dev>
References: <348202@nixpkgs.nixlore.dev> <348202.rc2596386693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348202#discussion_r2596500951
X-GitHub-Login: tobim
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

I believe setting env variables to 1 for turning something on is much more common than any other value, and the value that nixlang `true` translates to in the build environment is not immediately obvious to the reader. Therefore I'd prefer keeping it as `1`.
