From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ld64: 951.9 -> 954.16
Date: Thu, 16 Jan 2025 20:41:46 +0000
Message-ID: <369988.rc1919171248@nixpkgs.nixlore.dev>
In-Reply-To: <369988.patch.d91bce4ad55e@nixpkgs.nixlore.dev>
References: <369988@nixpkgs.nixlore.dev> <369988.patch.d91bce4ad55e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369988#discussion_r1919171248
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/package.nix b/pkgs/by-name/ld/ld64/package.nix
> @@ -170,7 +141,8 @@ stdenv.mkDerivation (finalAttrs: {
>    mesonFlags = [
>      (lib.mesonOption "b_ndebug" "if-release")
>      (lib.mesonOption "default_library" (if stdenv.hostPlatform.isStatic then "static" else "shared"))
> -  ] ++ lib.optionals (targetPrefix != "") [ (lib.mesonOption "target_prefix" targetPrefix) ];
> +    (lib.mesonOption "libllvm_path" "${lib.getLib llvm}")

nit:
```suggestion
    (lib.mesonOption "libllvm_path" (lib.getLib llvm))
```
