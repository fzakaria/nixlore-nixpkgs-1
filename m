From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apparmor: fix cross for different bit depths between build and host
Date: Sat, 10 May 2025 08:40:02 +0000
Message-ID: <405818.rc2083042692@nixpkgs.nixlore.dev>
In-Reply-To: <405818.patch.66bd1333413f@nixpkgs.nixlore.dev>
References: <405818@nixpkgs.nixlore.dev> <405818.patch.66bd1333413f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405818#discussion_r2083042692
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libapparmor/package.nix b/pkgs/by-name/li/libapparmor/package.nix
> @@ -12,7 +12,9 @@
>      stdenv.hostPlatform == stdenv.buildPlatform && lib.meta.availableOn stdenv.hostPlatform perl,
>    perl,
>    withPython ?
> -    !stdenv.hostPlatform.isStatic && lib.meta.availableOn stdenv.hostPlatform python3Packages.python,
> +    !stdenv.hostPlatform.isStatic # static can't load python libraries
> +    && lib.meta.availableOn stdenv.hostPlatform python3Packages.python # no python if unavailable
> +    && stdenv.hostPlatform.parsed.cpu.bits == stdenv.buildPlatform.parsed.cpu.bits, # m4 python include script fails if cpu bit depth is different accross machines

```suggestion
    && stdenv.hostPlatform.parsed.cpu.bits == stdenv.buildPlatform.parsed.cpu.bits, # m4 python include script fails if cpu bit depth is different across machines
```
