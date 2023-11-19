From: "beeb" <beeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: fix build with clang 16
Date: Sun, 19 Nov 2023 21:48:25 +0000
Message-ID: <268191.c1817988022@nixpkgs.nixlore.dev>
In-Reply-To: <268191@nixpkgs.nixlore.dev>
References: <268191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268191#issuecomment-1817988022
X-GitHub-Login: beeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I concede it's weird because it builds fine when I do `nix shell nixpkgs#helix` but when I add it to my home-manager config (there is a built-in [`programs.helix.enable`](https://nix-community.github.io/home-manager/options.html#opt-programs.helix.enable)) I get the error. It was building fine before the patch with home-manager. Could you try that maybe?

Here is the full error:

```
162 grammars built now
        ["astro", "awk", "bash", "bass", "beancount", "bibtex", "bicep", "blueprint", "c", "c-sharp", "capnp", "clojure", "cmake", "comment", "cpon", "cpp", "css", "cue", "d", "dart", "devicetree", "dhall", "diff", "docke>
  Failure 1/1: rescript Parser compilation failed.
  Stdout:
  Stderr: /private/tmp/nix-build-helix-23.10.drv-0/source/runtime/grammars/sources/rescript/src/scanner.c:134:9: error: type specifier missing, defaults to 'int'; ISO C99 and later do not support implicit int [-Wimplicit->
    const in_string = state->in_quotes || state->in_backticks;
    ~~~~~ ^
    int
  /private/tmp/nix-build-helix-23.10.drv-0/source/runtime/grammars/sources/rescript/src/scanner.c:184:10: warning: unused variable 'is_unnested' [-Wunused-variable]
      bool is_unnested = state->parens_nesting == 0;
           ^
  1 warning and 1 error generated.


  --- stderr
  thread 'main' panicked at helix-term/build.rs:7:14:
  Failed to compile tree-sitter grammars: 1 grammars failed to build
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
  ```
