From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: link against Nix dependencies, fix Darwin builds, and add NixOS module
Date: Tue, 04 Feb 2025 18:43:53 +0000
Message-ID: <365493.rc1941720036@nixpkgs.nixlore.dev>
In-Reply-To: <365493.rc1941605568@nixpkgs.nixlore.dev>
References: <365493@nixpkgs.nixlore.dev> <365493.rc1941605568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365493#discussion_r1941720036
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluent-bit/package.nix b/pkgs/by-name/fl/fluent-bit/package.nix
> @@ -1,81 +1,147 @@
> [...]
> +  # The initial value of `SYSTEMD_UNITDIR` is set in `cmake/FindJournald` which uses pkg-config to find the systemd
> +  # unit directory. `src/CMakeLists.txt` only sets `SYSTEMD_UNITDIR` to `/lib/systemd/system` if it's unset.
> +  #
> +  # Unfortunately, this resolves to systemd's Nix store path which is immutable. Consequently, CMake fails when trying
> +  # to install fluent-bit's systemd unit files to the systemd Nix store path.
> +  #
> +  # We fix this by replacing `${SYSTEMD_UNITDIR}` instances in `src/CMakeLists.txt`.
> +  postPatch = ''

It doesn't apparently. I get this error without the patch:

```text
error: builder for '/nix/store/zj09n5w7n35h7xim3gf3h3mj05m9v93q-fluent-bit-3.2.5.drv' failed with exit code 2;
       last 25 log lines:
       > -- Installing: /nix/store/7n4fp91l8nkpwjjqagw6k978ih4x35ky-fluent-bit-3.2.5/include/monkey/mk_core/mk_macros.h
       > -- Installing: /nix/store/7n4fp91l8nkpwjjqagw6k978ih4x35ky-fluent-bit-3.2.5/include/monkey/mk_core/mk_memory.h
       > -- Installing: /nix/store/7n4fp91l8nkpwjjqagw6k978ih4x35ky-fluent-bit-3.2.5/include/monkey/mk_core/mk_pipe.h
       > -- Installing: /nix/store/7n4fp91l8nkpwjjqagw6k978ih4x35ky-fluent-bit-3.2.5/include/monkey/mk_core/mk_pthread.h
       > -- Installing: /nix/store/7n4fp91l8nkpwjjqagw6k978ih4x35ky-fluent-bit-3.2.5/include/monkey/mk_core/mk_rconf.h
       > -- Installing: /nix/store/7n4fp91l8nkpwjjqagw6k978ih4x35ky-fluent-bit-3.2.5/include/monkey/mk_core/mk_sleep.h
       > -- Installing: /nix/store/7n4fp91l8nkpwjjqagw6k978ih4x35ky-fluent-bit-3.2.5/include/monkey/mk_core/mk_string.h
       > -- Installing: /nix/store/7n4fp91l8nkpwjjqagw6k978ih4x35ky-fluent-bit-3.2.5/include/monkey/mk_core/mk_thread.h
       > -- Installing: /nix/store/7n4fp91l8nkpwjjqagw6k978ih4x35ky-fluent-bit-3.2.5/include/monkey/mk_core/mk_thread_channel.h
       > -- Installing: /nix/store/7n4fp91l8nkpwjjqagw6k978ih4x35ky-fluent-bit-3.2.5/include/monkey/mk_core/mk_uio.h
       > -- Installing: /nix/store/7n4fp91l8nkpwjjqagw6k978ih4x35ky-fluent-bit-3.2.5/include/monkey/mk_core/mk_unistd.h
       > -- Installing: /nix/store/7n4fp91l8nkpwjjqagw6k978ih4x35ky-fluent-bit-3.2.5/include/monkey/mk_core/mk_utils.h
       > -- Installing: /nix/store/7n4fp91l8nkpwjjqagw6k978ih4x35ky-fluent-bit-3.2.5/include/libco.h
       > -- Installing: /nix/store/7n4fp91l8nkpwjjqagw6k978ih4x35ky-fluent-bit-3.2.5/include/settings.h
       > -- Installing: /nix/store/7n4fp91l8nkpwjjqagw6k978ih4x35ky-fluent-bit-3.2.5/lib/fluent-bit/libfluent-bit.so
       > -- Installing: /nix/store/7n4fp91l8nkpwjjqagw6k978ih4x35ky-fluent-bit-3.2.5/bin/fluent-bit
       > CMake Error at src/cmake_install.cmake:105 (file):
       >   file cannot create directory:
       >   /nix/store/b5nslvx24h0b1m4iml7cykg4dwwf8b7k-systemd-257.2/lib/systemd/system.
       >   Maybe need administrative privileges.
       > Call Stack (most recent call first):
       >   cmake_install.cmake:52 (include)
       >
       >
       > make: *** [Makefile:120: install] Error 1
       For full logs, run 'nix log /nix/store/zj09n5w7n35h7xim3gf3h3mj05m9v93q-fluent-bit-3.2.5.drv'.
```

Maybe I'm not including some CMake or systemd build input in the right way.
