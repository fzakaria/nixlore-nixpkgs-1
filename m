From: "MikaelFangel" <MikaelFangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] syncat: init at 3.5.0
Date: Thu, 19 Oct 2023 21:24:53 +0000
Message-ID: <261889.rc1366129585@nixpkgs.nixlore.dev>
In-Reply-To: <261889.rc1366077014@nixpkgs.nixlore.dev>
References: <261889@nixpkgs.nixlore.dev> <261889.rc1366077014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261889#discussion_r1366129585
X-GitHub-Login: MikaelFangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/syncat/package.nix b/pkgs/by-name/sy/syncat/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-9DqdAcCfebCQwgF5R5ZXaO5Y7uNnNyHznQG7BgIKgYo=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ openssl libgit2 ];
> +
> +  doCheck = false;

I disabled it because of this output from the checkPhase (:

### Output from tests enabled:
```
Executing cargoCheckHook
++ cargo test -j 12 --release --target x86_64-unknown-linux-gnu --frozen -- --test-threads=12
   Compiling tree-sitter v0.20.10
   Compiling openssl-sys v0.9.93
   Compiling libz-sys v1.1.12
   Compiling syncat-stylesheet v2.4.0 (/build/source/syncat-stylesheet)
   Compiling libloading v0.5.2
   Compiling syncat-stylesheet v2.4.0
   Compiling libssh2-sys v0.2.23
   Compiling libgit2-sys v0.14.2+1.5.1
   Compiling git2 v0.16.1
   Compiling syncat v3.4.0 (/build/source/syncat)
    Finished release [optimized] target(s) in 17.49s
     Running unittests src/main.rs (target/x86_64-unknown-linux-gnu/release/deps/syncat-fb39913fcb947a33)

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

     Running unittests src/lib.rs (target/x86_64-unknown-linux-gnu/release/deps/syncat_stylesheet-4d1c0d2d45b18adf)

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

   Doc-tests syncat-stylesheet

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

Finished cargoCheckHook
```
