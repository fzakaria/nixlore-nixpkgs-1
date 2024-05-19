From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: 17.0.6 -> 18.1.5 on Linux
Date: Sun, 19 May 2024 23:51:01 +0000
Message-ID: <312981.rc1606127634@nixpkgs.nixlore.dev>
In-Reply-To: <312981.rc1606123715@nixpkgs.nixlore.dev>
References: <312981@nixpkgs.nixlore.dev> <312981.rc1606123715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312981#discussion_r1606127634
X-GitHub-Login: RossComputerGuy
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

Yeah well, in the PR title, it states that this is only a Linux upgrade. I'm not sure why we don't specify `"latest"` instead. However the likely reason is because LLVM is a core package and one bad change that is untested could break a lot. I'm sure with how long LLVM 18 has been out, it is okay to change now.
