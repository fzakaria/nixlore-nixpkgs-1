From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shader-slang: 2025.4 -> 2025.6.1
Date: Sun, 16 Feb 2025 20:56:57 +0000
Message-ID: <380203.rc1957412880@nixpkgs.nixlore.dev>
In-Reply-To: <380203.rc1957412095@nixpkgs.nixlore.dev>
References: <380203@nixpkgs.nixlore.dev> <380203.rc1957412095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380203#discussion_r1957412880
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shader-slang/package.nix b/pkgs/by-name/sh/shader-slang/package.nix
> @@ -26,15 +26,19 @@
>    withSharedLLVM ? withLLVM,
>  }:
>  
> +let
> +  minVersionSpirvHeaders = "1.4.305";
> +  devendorSpirvHeaders = lib.versionAtLeast spirv-headers.version minVersionSpirvHeaders;

The other alternative would be to always wait for a new spirv-headers release before updating shader-slang when this happens
