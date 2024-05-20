From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: 17.0.6 -> 18.1.5 on Linux
Date: Mon, 20 May 2024 00:10:25 +0000
Message-ID: <312981.rc1606131482@nixpkgs.nixlore.dev>
In-Reply-To: <312981.rc1606123715@nixpkgs.nixlore.dev>
References: <312981@nixpkgs.nixlore.dev> <312981.rc1606123715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312981#discussion_r1606131482
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16269,7 +16269,7 @@ with pkgs;
>        /**/ if platform.isDarwin then 16
>        else if platform.isFreeBSD then 16
>        else if platform.isAndroid then 12
> -      else if platform.isLinux then 17
> +      else if platform.isLinux then 18
>        else if platform.isWasm then 16
>        # For unknown systems, assume the latest version is required.

@Smaug123 #312617 bumps the LLVM version for other platforms to `18`.

@RossComputerGuy I believe we can't use `llvmPackages_latest` here because it's an alias:
https://github.com/NixOS/nixpkgs/blob/454d208c022ea7b3fe9007dafaf3a617f74fcd44/pkgs/top-level/aliases.nix#L1418
