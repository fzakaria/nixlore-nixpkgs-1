From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rkboot: init
Date: Sat, 20 Apr 2024 18:34:21 +0000
Message-ID: <303370.rc1573366451@nixpkgs.nixlore.dev>
In-Reply-To: <303370.patch.8463dad6c820@nixpkgs.nixlore.dev>
References: <303370@nixpkgs.nixlore.dev> <303370.patch.8463dad6c820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303370#discussion_r1573366451
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rk/rkboot/package.nix b/pkgs/by-name/rk/rkboot/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +      # x86_64 only. Though we use box64 to emulate if building on aarch64-linux
> +      ${lib.optionalString stdenv.isAarch64 "${lib.getExe box64}"} ./tools/boot_merger "$i" || true
> +    done
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out
> +    mv rkboot $out/bin

When running on aarch64, this only produces an empty directory:

```
sh: lscpu: not found
Running on Unknown CPU with 8 Cores
Params database has 14 entries
Box64 with Dynarec v0.2.6 nogit built on Jan  1 1980 00:00:00
BOX64: Detected 48bits at least of address space
Error: PageSize configuration is wrong: configured with 4096, but got 16384
Dynarec for ARM64, with extension: ASIMD AES CRC32 PMULL SHA1 SHA2 USCAT FLAGM FLAGM2 FRINT PageSize:16384 sh: lscpu: not found
sh: lscpu: not found
Running on Unknown CPU with 8 Cores
Params database has 14 entries
Box64 with Dynarec v0.2.6 nogit built on Jan  1 1980 00:00:00
BOX64: Detected 48bits at least of address space
Error: PageSize configuration is wrong: configured with 4096, but got 16384
Dynarec for ARM64, with extension: ASIMD AES CRC32 PMULL SHA1 SHA2 USCAT FLAGM FLAGM2 FRINT PageSize:16384 sh: lscpu: not found
sh: lscpu: not found
Running on Unknown CPU with 8 Cores
Params database has 14 entries
Box64 with Dynarec v0.2.6 nogit built on Jan  1 1980 00:00:00
BOX64: Detected 48bits at least of address space
Error: PageSize configuration is wrong: configured with 4096, but got 16384
Running phase: installPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/1aliw7sava4z2yijmh9vx9f77qi323qb-rkboot
checking for references to /build/ in /nix/store/1aliw7sava4z2yijmh9vx9f77qi323qb-rkboot...
patching script interpreter paths in /nix/store/1aliw7sava4z2yijmh9vx9f77qi323qb-rkboot
stripping (with command strip and flags -S -p) in  /nix/store/1aliw7sava4z2yijmh9vx9f77qi323qb-rkboot/bin
/nix/store/1aliw7sava4z2yijmh9vx9f77qi323qb-rkboot
 flokli@m2air  ~/nixpkgs   master ↑39600  find result/
result/
result/bin
```

Can you fix this, or make it x86_64-linux only?
