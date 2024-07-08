From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_{13,14,15,16,17,18,git}: commonify the default.nix
Date: Mon, 08 Jul 2024 23:43:56 +0000
Message-ID: <325175.rc1669448395@nixpkgs.nixlore.dev>
In-Reply-To: <325175.rc1669271578@nixpkgs.nixlore.dev>
References: <325175@nixpkgs.nixlore.dev> <325175.rc1669271578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325175#discussion_r1669448395
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -0,0 +1,742 @@
> [...]
> +            # of this preprocessor symbol in `lldb` with its expansion.
> +            #
> +            # See here for some context:
> +            # https://github.com/NixOS/nixpkgs/pull/194634#issuecomment-1272129132
> +            ++ lib.optional (
> +              stdenv.targetPlatform.isDarwin
> +              && !stdenv.targetPlatform.isAarch64
> +              && (lib.versionOlder darwin.apple_sdk.sdk.version "11.0")

Sweet, I've made the change. Not gonna push until #324155 is merged.
