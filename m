From: "kazani-dev" <kazani-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libpeas2 cannot find lua lgi package
Date: Thu, 04 Apr 2024 22:33:30 +0000
Message-ID: <301380.c2038371799@nixpkgs.nixlore.dev>
In-Reply-To: <301380@nixpkgs.nixlore.dev>
References: <301380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301380#issuecomment-2038371799
X-GitHub-Login: kazani-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to add that I get an error in the `libpeas` build when trying to build `gnome-builder`, but not when directly building libpeas (and I also get the same error when trying to rebuild my system)

```bash
$ nix build nixpkgs#gnome-builder
error: builder for '/nix/store/lb0wgpa45fc4lx8hica7zmy9r6dpcq3f-libpeas-2.0.1.drv' failed with exit code 1;
       last 10 log lines:
       > Compiler for C supports link arguments -Wl,-z,relro: YES
       > Compiler for C supports link arguments -Wl,-z,now: YES
       > Compiler for C supports link arguments -Wl,-Bsymbolic: YES
       > Compiler for C supports link arguments -fno-plt: YES
       > Compiler for C supports arguments -fvisibility=hidden: YES
       > Configuring config.h using configuration
       >
       > meson.build:404:2: ERROR: Problem encountered: Lua51 requested but failed to locate suitable Lua51 and LGI support
       >
       > A full log can be found at /build/libpeas-2.0.1/build/meson-logs/meson-log.txt
       For full logs, run 'nix log /nix/store/lb0wgpa45fc4lx8hica7zmy9r6dpcq3f-libpeas-2.0.1.drv'.
error: 1 dependencies of derivation '/nix/store/ghkc30l1q8zqzqw2jsac4g20rbp8jx32-gnome-builder-45.0.drv' failed to build
```

Edit: I cannot build `libpeas2` directly. I was building `libpeas` on accident (because the original issue had a command to build `nixpkgs#libpeas`).
