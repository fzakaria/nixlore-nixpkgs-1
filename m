From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chicken: prevent "cross" feature for native build
Date: Sat, 30 Dec 2023 01:42:20 +0000
Message-ID: <277616.rc1438455481@nixpkgs.nixlore.dev>
In-Reply-To: <277616.patch.a886adb9d018@nixpkgs.nixlore.dev>
References: <277616@nixpkgs.nixlore.dev> <277616.patch.a886adb9d018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277616#discussion_r1438455481
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/5/chicken.nix b/pkgs/development/compilers/chicken/5/chicken.nix
> @@ -35,14 +35,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    "TARGET_CXX_COMPILER=${stdenv.cc}/bin/${stdenv.cc.targetPrefix}c++"
>    ] ++ (lib.optionals stdenv.isDarwin [
>      "XCODE_TOOL_PATH=${darwin.binutils.bintools}/bin"
>      "LINKER_OPTIONS=-headerpad_max_install_names"
>      "POSTINSTALL_PROGRAM=install_name_tool"
>    ]) ++ (lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
>      "HOSTSYSTEM=${stdenv.hostPlatform.config}"
> +    # These two options have been deliberately placed here to prevent the

I'm not sure we need this comment.  To me this is all intuitive.  This is the standard way of checking for a cross config, and the variables in this block are all cross-related.
