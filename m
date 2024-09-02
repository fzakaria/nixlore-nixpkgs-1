From: "ro6" <ro6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bear fails with erro
Date: Mon, 02 Sep 2024 02:48:34 +0000
Message-ID: <275145.c2323701650@nixpkgs.nixlore.dev>
In-Reply-To: <275145@nixpkgs.nixlore.dev>
References: <275145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275145#issuecomment-2323701650
X-GitHub-Login: ro6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still doesn't work for me. Is there some requirement that that Bear be built against an older version of glibc than what you run it with? In that case, I may need to pin an older version since I'm running on CentOS 7 with glibc 2.17. Or maybe I just need to set up the environment so bear dynamically links against a glibc from the nix store at runtime? I don't know bear internals enough to know how it interacts with the program being wrapped, and whether their glibc versions need to be compatible.

I'm still getting errors like:

```
make: /lib64/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/f4szlnrx9x7nhm026qg0nraxw4v5d304-bear-3.1.4/lib/bear/libexec.so)
make: /lib64/libc.so.6: version `GLIBC_2.33' not found (required by /nix/store/f4szlnrx9x7nhm026qg0nraxw4v5d304-bear-3.1.4/lib/bear/libexec.so)
make: /lib64/libc.so.6: version `GLIBC_2.36' not found (required by /nix/store/wlffq5p6mxxgfap10sav3ij936jzqm59-glibc-2.39-52/lib/libdl.so.2)
make: /lib64/libc.so.6: version `GLIBC_ABI_DT_RELR' not found (required by /nix/store/wlffq5p6mxxgfap10sav3ij936jzqm59-glibc-2.39-52/lib/libdl.so.2)
make: /lib64/libc.so.6: version `GLIBC_2.38' not found (required by /nix/store/zx9zgvy2nsxcmpn0fzx277m5lk352cdf-gcc-13.3.0-lib/lib/libstdc++.so.6)
make: /lib64/libc.so.6: version `GLIBC_2.26' not found (required by /nix/store/zx9zgvy2nsxcmpn0fzx277m5lk352cdf-gcc-13.3.0-lib/lib/libstdc++.so.6)
make: /lib64/libc.so.6: version `GLIBC_2.33' not found (required by /nix/store/zx9zgvy2nsxcmpn0fzx277m5lk352cdf-gcc-13.3.0-lib/lib/libstdc++.so.6)
make: /lib64/libc.so.6: version `GLIBC_2.25' not found (required by /nix/store/zx9zgvy2nsxcmpn0fzx277m5lk352cdf-gcc-13.3.0-lib/lib/libstdc++.so.6)
make: /lib64/libc.so.6: version `GLIBC_2.18' not found (required by /nix/store/zx9zgvy2nsxcmpn0fzx277m5lk352cdf-gcc-13.3.0-lib/lib/libstdc++.so.6)
make: /lib64/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/zx9zgvy2nsxcmpn0fzx277m5lk352cdf-gcc-13.3.0-lib/lib/libstdc++.so.6)
make: /lib64/libc.so.6: version `GLIBC_2.36' not found (required by /nix/store/zx9zgvy2nsxcmpn0fzx277m5lk352cdf-gcc-13.3.0-lib/lib/libstdc++.so.6)
make: /lib64/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/zx9zgvy2nsxcmpn0fzx277m5lk352cdf-gcc-13.3.0-lib/lib/libstdc++.so.6)
make: /lib64/libc.so.6: version `GLIBC_2.36' not found (required by /nix/store/wlffq5p6mxxgfap10sav3ij936jzqm59-glibc-2.39-52/lib/libm.so.6)
make: /lib64/libc.so.6: version `GLIBC_ABI_DT_RELR' not found (required by /nix/store/wlffq5p6mxxgfap10sav3ij936jzqm59-glibc-2.39-52/lib/libm.so.6)
make: /lib64/libc.so.6: version `GLIBC_2.35' not found (required by /nix/store/zx9zgvy2nsxcmpn0fzx277m5lk352cdf-gcc-13.3.0-lib/lib/libgcc_s.so.1)
make: /lib64/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/zx9zgvy2nsxcmpn0fzx277m5lk352cdf-gcc-13.3.0-lib/lib/libgcc_s.so.1)
```
