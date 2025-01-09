From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages.libc: init at 20.0.0-unstable-2024-12-08
Date: Thu, 09 Jan 2025 19:19:59 +0000
Message-ID: <363449.rc1909324131@nixpkgs.nixlore.dev>
In-Reply-To: <363449.rc1900175832@nixpkgs.nixlore.dev>
References: <363449@nixpkgs.nixlore.dev> <363449.rc1900175832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363449#discussion_r1909324131
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -91,7 +91,7 @@ let
>          && final.parsed.kernel == platform.parsed.kernel;
>        isCompatible = _: throw "2022-05-23: isCompatible has been removed in favor of canExecute, refer to the 22.11 changelog for details";
>        # Derived meta-data
> -      useLLVM = final.isFreeBSD || final.isOpenBSD;
> +      useLLVM = final.isFreeBSD || final.isOpenBSD || final.isLLVMLibc;

Yeah, I could drop the LLVM toolchain part once the composable PR lands. It won't work properly without it.
