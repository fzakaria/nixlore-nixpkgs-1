From: "deldotbrain" <deldotbrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libtomcrypt should propagate CFLAGS
Date: Sat, 05 Oct 2024 18:05:51 +0000
Message-ID: <346707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346707
X-GitHub-Login: deldotbrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
libtomcrypt uses CFLAGS to configure the library. If CFLAGS don't match between libtomcrypt and other packages that use it, breakage can result. Currently, CFLAGS are not propagated, so dependent packages need to manually set them to match.

I encountered this issue while replacing a program's vendored libraries. Without `LTC_PTHREAD` set in the program, the size and layout of `prng_state` differed between it and nixpkgs' libtomcrypt. Calling `rng_make_prng` would write past the end of the structure while initializing it, corrupting glibc's malloc metadata in the process.

### Steps To Reproduce
1. I wrote a minimal sample, `nix run` it:
```nix
{ stdenv
, writeTextDir
, pkg-config
, libtomcrypt
}:

stdenv.mkDerivation {
  name = "ltc-cflags-poc";

  nativeBuildInputs = [ pkg-config ];
  buildInputs = [ libtomcrypt ];

  #NIX_CFLAGS_COMPILE = "-DUSE_LTM -DLTM_DESC -DLTC_PTHREAD";

  buildPhase = "cc $src/test.c $(pkg-config --cflags --libs libtomcrypt) -o test";

  installPhase = "install -Dm555 test $out/bin/test";

  meta.mainProgram = "test";

  src = writeTextDir "test.c" ''
    #include <stdio.h>
    #include <tomcrypt.h>

    int main(int argc, char **argv) {
      // Initialize the yarrow PRNG, including some pthread bits:
      int yarrow_wprng = register_prng(&yarrow_desc);
      prng_state* yarrow_state = malloc(sizeof(prng_state));
      if (rng_make_prng(128, yarrow_wprng, yarrow_state, NULL) == -1) {
        fprintf(stderr, "error initializing prng");
        return 1;
      }

      // LTC has now accidentally corrupted glibc's malloc metadata for
      // yarrow_state. Doing another allocation will detect it.
      malloc(1);

      // If prng_state were stack-allocated instead, SSP would detect a
      // stack smashing attempt when main() returns.
      return 0;
    }
  '';
}
```
2. The program crashes with an error from glibc

### Expected behavior
The sample code above should compile and run without errors.

Uncommenting `NIX_CFLAGS_COMPILE` and `nix run`-ing again works fine.

### Notify maintainers
No maintainers are listed

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/346707
