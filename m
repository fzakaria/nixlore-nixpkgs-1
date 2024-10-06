From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.materialx: enable MSL support on x86_64-darwin
Date: Sun, 06 Oct 2024 19:51:47 +0000
Message-ID: <346930.rc1789227116@nixpkgs.nixlore.dev>
In-Reply-To: <346930.patch.088dce914530@nixpkgs.nixlore.dev>
References: <346930@nixpkgs.nixlore.dev> <346930.patch.088dce914530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346930#discussion_r1789227116
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/materialx/default.nix b/pkgs/development/python-modules/materialx/default.nix
> @@ -53,10 +51,7 @@ buildPythonPackage rec {
>    cmakeFlags = [
>      (lib.cmakeBool "MATERIALX_BUILD_OIIO" true)
>      (lib.cmakeBool "MATERIALX_BUILD_PYTHON" true)
> -    # don't build MSL shader back-end on x86_x64-darwin, as it requires a newer SDK with metal support
> -    (lib.cmakeBool "MATERIALX_BUILD_GEN_MSL" (
> -      stdenv.hostPlatform.isLinux || (stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isDarwin)
> -    ))
> +    (lib.cmakeBool "MATERIALX_BUILD_GEN_MSL" stdenv.hostPlatform.isLinux)

This should be `|| stdenv.hostPlatform.isDarwin`, right?
