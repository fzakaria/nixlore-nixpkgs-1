From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hare: unstable-2023-10-23 -> unstable-2023-11-27; harec: unstable-2023-10-22 -> unstable-2023-11-29
Date: Mon, 04 Dec 2023 21:31:19 +0000
Message-ID: <271476.rc1414525741@nixpkgs.nixlore.dev>
In-Reply-To: <271476.rc1413572350@nixpkgs.nixlore.dev>
References: <271476@nixpkgs.nixlore.dev> <271476.rc1413572350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271476#discussion_r1414525741
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hare/package.nix b/pkgs/by-name/ha/hare/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +    else if stdenv.hostPlatform.isAarch64 then "aarch64"
> +    else if stdenv.hostPlatform.isRiscV64 then "riscv64"
> +    else builtins.throw "Unsupported architecture: ${stdenv.hostPlatform.system}";
> +  platform =
> +    if stdenv.hostPlatform.isLinux then "linux"
> +    else if stdenv.hostPlatform.isFreeBSD then "freebsd"
> +    else builtins.throw "Unsupported platform: ${stdenv.hostPlatform.system}";
> +in

Many thanks!, @a-n-n-a-l-e-e. Your `uname` solution makes the code much easier to read.

In regards to the assertions, I believe they are not needed because of `meta` attributes `platforms` and `badPlatforms`:
```
         package.meta.platforms = [
           "aarch64-linux"
           "x86_64-freebsd13"
           "x86_64-linux"
           "riscv64-linux"
         ]
         package.meta.badPlatforms = [
           "x86_64-darwin"
           "i686-darwin"
           "aarch64-darwin"
           "armv7a-darwin"
         ]
```
