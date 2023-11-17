From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustc: add a compiler wrapper
Date: Fri, 17 Nov 2023 16:51:27 +0000
Message-ID: <267876.c1816763078@nixpkgs.nixlore.dev>
In-Reply-To: <267876@nixpkgs.nixlore.dev>
References: <267876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267876#issuecomment-1816763078
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After building `rustc-wasm32` from this branch it still seems like it doesn't work. Here's `rustlib` for it:

```
❯ ll /nix/store/4wk8hliq73w8hv3zqv4rr5wi0va2diwc-rustc-1.73.0/lib/rustlib
.r--r--r--   41 root  1 Jan  1970  components
dr-xr-xr-x    - root  1 Jan  1970  etc
.r--r--r-- 4.0k root  1 Jan  1970  manifest-rust-std-x86_64-unknown-linux-gnu
.r--r--r-- 1.9k root  1 Jan  1970  manifest-rustc
.r--r--r--    2 root  1 Jan  1970  rust-installer-version
dr-xr-xr-x    - root  1 Jan  1970  rustc-src
dr-xr-xr-x    - root  1 Jan  1970  x86_64-unknown-linux-gnu
```

As you can see there's no `wasm32-unknown-unknown` target. Here's what it looked like before https://github.com/NixOS/nixpkgs/pull/233628:

```
❯ la /nix/store/x6g46ksifk2559z5hky5n3x3vm2gi682-rustc-1.73.0/lib/rustlib/
.r--r--r--   72 root  1 Jan  1970  components
dr-xr-xr-x    - root  1 Jan  1970  etc
.r--r--r-- 3.8k root  1 Jan  1970  manifest-rust-std-wasm32-unknown-unknown
.r--r--r-- 4.0k root  1 Jan  1970  manifest-rust-std-x86_64-unknown-linux-gnu
.r--r--r-- 1.9k root  1 Jan  1970  manifest-rustc
.r--r--r--    2 root  1 Jan  1970  rust-installer-version
dr-xr-xr-x    - root  1 Jan  1970  rustc-src
dr-xr-xr-x    - root  1 Jan  1970  wasm32-unknown-unknown
dr-xr-xr-x    - root  1 Jan  1970  x86_64-unknown-linux-gnu
```
