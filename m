From: "errnoh" <errnoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZLUDA: init at 3
Date: Thu, 22 Feb 2024 12:27:35 +0000
Message-ID: <288644.c1959355645@nixpkgs.nixlore.dev>
In-Reply-To: <288644@nixpkgs.nixlore.dev>
References: <288644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288644#issuecomment-1959355645
X-GitHub-Login: errnoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, just ran out of disk space for couple days which prevented me from building things :sweat_smile:. Anyways, getting closer. With the latest changes the llvm part actually seems to compile fine, but errors later in compilation with the following:

```
   Compiling dynasmrt v1.2.3
error: failed to run custom build command for `zluda v0.0.0 (/build/source/zluda)`

Caused by:
  process didn't exit successfully: `/build/source/target/release/build/zluda-80c9fbe76904c49f/build-script-build` (exit status: 101)
  --- stderr
  thread 'main' panicked at zluda/build.rs:4:29:
  called `Result::unwrap()` on an `Err` value: could not find repository from '/build/source/zluda'; class=Repository (6); code=NotFound (-3)
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
error: builder for '/nix/store/1almnpy0bpkmsa1gm3c0g2hxg3fvpivf-zluda-3.drv' failed with exit code 101;
       last 10 log lines:
       >    Compiling dynasmrt v1.2.3
       > error: failed to run custom build command for `zluda v0.0.0 (/build/source/zluda)`
       >
       > Caused by:
       >   process didn't exit successfully: `/build/source/target/release/build/zluda-80c9fbe76904c49f/build-script-build` (exit status: 101)
       >   --- stderr
       >   thread 'main' panicked at zluda/build.rs:4:29:
       >   called `Result::unwrap()` on an `Err` value: could not find repository from '/build/source/zluda'; class=Repository (6); code=NotFound (-3)
       >   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run 'nix log /nix/store/1almnpy0bpkmsa1gm3c0g2hxg3fvpivf-zluda-3.drv'.
  ```

zluda/build.rs is the following (https://github.com/vosen/ZLUDA/blob/master/zluda/build.rs):

```
use vergen::{Config, vergen};

fn main() {
  vergen(Config::default()).unwrap()
}
```
