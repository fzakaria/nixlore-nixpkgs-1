From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xev{d,e}: Fix darwin build
Date: Tue, 23 Jul 2024 15:40:10 +0000
Message-ID: <328422.rc1688289881@nixpkgs.nixlore.dev>
In-Reply-To: <328422.rc1688207633@nixpkgs.nixlore.dev>
References: <328422@nixpkgs.nixlore.dev> <328422.rc1688207633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328422#discussion_r1688289881
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xeve/package.nix b/pkgs/by-name/xe/xeve/package.nix
> @@ -17,18 +18,61 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  cmakeFlags = let inherit (lib) cmakeBool cmakeFeature optional;
> +                   inherit (stdenv.hostPlatform) isAarch64 isDarwin;
> +                in optional isAarch64 (cmakeBool "ARM" true)
> +                ++ optional isDarwin
> +                            (cmakeFeature "CMAKE_SYSTEM_NAME" "Darwin");
> +
> +  env.NIX_CFLAGS_COMPILE = builtins.toString (
> +    builtins.map (w: "-Wno-error=" + w) [

The CmakeLists.txt includes it already so I'd be surprised if it's required on Linux?
