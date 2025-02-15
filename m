From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tailwindcss_4: init at 4.0.6
Date: Sat, 15 Feb 2025 16:56:05 +0000
Message-ID: <380210.c2661003004@nixpkgs.nixlore.dev>
In-Reply-To: <380210@nixpkgs.nixlore.dev>
References: <380210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380210#issuecomment-2661003004
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package won't work as-is. v4 is a dynamically linked binary. It'll look like it works on the build host (until GC), but copy to another host and it'll fail.

```
➜ /nix/store/639lq201pds47qvxg0hkangrnyhh4njj-tailwindcss_4-4.0.6/bin/tailwindcss 
Could not start dynamically linked executable: /nix/store/639lq201pds47qvxg0hkangrnyhh4njj-tailwindcss_4-4.0.6/bin/tailwindcss
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld

✗ ldd /nix/store/639lq201pds47qvxg0hkangrnyhh4njj-tailwindcss_4-4.0.6/bin/tailwindcss
	linux-vdso.so.1 (0x00007f851a79b000)
	libc.so.6 => /nix/store/nqb2ns2d1lahnd5ncwmn6k84qfd7vx2k-glibc-2.40-36/lib/libc.so.6 (0x00007f851a59c000)
	/lib64/ld-linux-x86-64.so.2 => /nix/store/nqb2ns2d1lahnd5ncwmn6k84qfd7vx2k-glibc-2.40-36/lib64/ld-linux-x86-64.so.2 (0x00007f851a79d000)
	libpthread.so.0 => /nix/store/nqb2ns2d1lahnd5ncwmn6k84qfd7vx2k-glibc-2.40-36/lib/libpthread.so.0 (0x00007f851a597000)
	libdl.so.2 => /nix/store/nqb2ns2d1lahnd5ncwmn6k84qfd7vx2k-glibc-2.40-36/lib/libdl.so.2 (0x00007f851a592000)
	libm.so.6 => /nix/store/nqb2ns2d1lahnd5ncwmn6k84qfd7vx2k-glibc-2.40-36/lib/libm.so.6 (0x00007f851a4ab000)
```
