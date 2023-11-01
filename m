From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneVPL for intel gpus
Date: Wed, 01 Nov 2023 08:05:50 +0000
Message-ID: <264621.rc1378498685@nixpkgs.nixlore.dev>
In-Reply-To: <264621.r1707740327@nixpkgs.nixlore.dev>
References: <264621@nixpkgs.nixlore.dev> <264621.r1707740327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264621#discussion_r1378498685
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/oneVPL-intel-gpu/default.nix b/pkgs/development/libraries/oneVPL-intel-gpu/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  meta = {
> +    description = "oneAPI Video Processing Library Intel GPU implementation";
> +    homepage = "https://github.com/oneapi-src/oneVPL-intel-gpu";
> +    changelog = "";
> +    license = [ lib.licenses.mit ];
> +    platforms = lib.platforms.linux;
> +    broken = stdenv.hostPlatform.isAarch64;

```suggestion
    broken = !stdenv.hostPlatform.isx86;
```
