From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libaom: fix building with llvm
Date: Sun, 16 Feb 2025 14:58:36 +0000
Message-ID: <374237.rc1957346063@nixpkgs.nixlore.dev>
In-Reply-To: <374237.rc1957345535@nixpkgs.nixlore.dev>
References: <374237@nixpkgs.nixlore.dev> <374237.rc1957345535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374237#discussion_r1957346063
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libaom/package.nix b/pkgs/by-name/li/libaom/package.nix
> @@ -77,7 +77,7 @@ stdenv.mkDerivation rec {
>        "-DCONFIG_TUNE_VMAF=1"
>      ]
>      ++ lib.optionals (isCross && !stdenv.hostPlatform.isx86) [
> -      "-DCMAKE_ASM_COMPILER=${stdenv.cc.targetPrefix}as"
> +      "-DCMAKE_ASM_COMPILER=${lib.getBin stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc"

Yeah, there was something weird going on so using the CC as an assembler fixes it. I think it was certain flags were being passed that LLVM's assembler didn't recognize but Clang did.
