From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_6_11: init at 6.11
Date: Wed, 25 Sep 2024 06:40:16 +0000
Message-ID: <342117.rc1774592098@nixpkgs.nixlore.dev>
In-Reply-To: <342117.rc1760216850@nixpkgs.nixlore.dev>
References: <342117@nixpkgs.nixlore.dev> <342117.rc1760216850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342117#discussion_r1774592098
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/perf/default.nix b/pkgs/os-specific/linux/kernel/perf/default.nix
> @@ -63,7 +63,7 @@ stdenv.mkDerivation {
>  
>    # Fix 6.10.0 holding pkg-config completely wrong.
>    # Patches from perf-tools-next, should be in 6.11 or hopefully backported.
> -  patches = lib.optionals (lib.versionAtLeast kernel.version "6.10") [
> +  patches = lib.optionals (lib.versions.majorMinor kernel.version == "6.10") [

You sure that this fixes perf? Fails for me @K900 @alyssais 

```
rror: builder for '/nix/store/7m0fhi4mdib79x91fadkq17d0xwvrmjs-perf-linux-6.11.drv' failed with exit code 1;
       last 17 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/xrhpizkr37hc6zj55ab2spsnl3gr8h64-linux-6.11.tar.xz
       > source root is linux-6.11
       > setting SOURCE_DATE_EPOCH to timestamp 1726412276 of file linux-6.11/virt/lib/irqbypass.c
       > Running phase: patchPhase
       > applying patch /nix/store/cklsdshnrdvfifqvh9v1wn403n18yds6-?id=0f0e1f44569061e3dc590cd0b8cb74d8fd53706b
       > patching file tools/build/feature/test-libtracefs.c
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 1 out of 1 hunk ignored -- saving rejects to file tools/build/feature/test-libtracefs.c.rej
       > patching file tools/perf/Makefile.config
       > Hunk #1 FAILED at 183.
       > Hunk #2 FAILED at 1178.
       > Hunk #3 FAILED at 1194.
       > Hunk #4 FAILED at 1315.
       > 4 out of 4 hunks FAILED -- saving rejects to file tools/perf/Makefile.config.rej
```
