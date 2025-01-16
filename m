From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rofi-file-browser: fix build for GCC 14
Date: Thu, 16 Jan 2025 14:54:27 +0000
Message-ID: <374127.rc1918704279@nixpkgs.nixlore.dev>
In-Reply-To: <374127.patch.e31fde00470e@nixpkgs.nixlore.dev>
References: <374127@nixpkgs.nixlore.dev> <374127.patch.e31fde00470e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374127#discussion_r1918704279
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rofi-file-browser/package.nix b/pkgs/by-name/ro/rofi-file-browser/package.nix
> @@ -37,6 +37,11 @@ stdenv.mkDerivation rec {
>  
>    ROFI_PLUGINS_DIR = "$out/lib/rofi";
>  
> +  NIX_CFLAGS_COMPILE = [

```suggestion
  env.NIX_CFLAGS_COMPILE = toString [
```
