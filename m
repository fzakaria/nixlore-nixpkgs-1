From: "sandptel" <sandptel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trawl: init at 0.2.5
Date: Mon, 26 May 2025 05:59:38 +0000
Message-ID: <388656.rc2106571087@nixpkgs.nixlore.dev>
In-Reply-To: <388656.rc2083290577@nixpkgs.nixlore.dev>
References: <388656@nixpkgs.nixlore.dev> <388656.rc2083290577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388656#discussion_r2106571087
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trawl/package.nix b/pkgs/by-name/tr/trawl/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "trawl";
> +  version = "0.2.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "sandptel";

I made some modifications and this works:
```
 postPatch = ''
    substituteInPlace trawldb/src/{lib,parser}.rs \
    --replace "/usr/bin/cpp" "${lib.getExe' gcc "cpp"}"
    substituteInPlace trawld/src/{lib,parser,tests}.rs \
    --replace "/usr/bin/cpp" "${lib.getExe' gcc "cpp"}"
  '';
  
```

but further down the line integration tests are failing:
```
test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

     Running tests/integration_tests.rs (target/debug/deps/integration_tests-17dd66111207da80)

running 7 tests
test clear ... FAILED
test edit ... FAILED
test query ... FAILED
test load ... FAILED
test merge ... FAILED
test filename ... FAILED
test query_all ... FAILED

failures:

---- clear stdout ----

thread 'clear' panicked at trawldb/tests/common.rs:68:29:
called `Result::unwrap()` on an `Err` value: MethodError(OwnedErrorName("org.freedesktop.DBus.Error.ServiceUnknown"), Some("The name org.regolith.Trawl was not provided by any .service files"), Msg { type: Error, serial: 3, sender: UniqueName("org.freedesktop.DBus"), reply-serial: 8, body: Signature("s"), fds: [] })
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- edit stdout ----

thread 'edit' panicked at trawldb/tests/common.rs:68:29:
called `Result::unwrap()` on an `Err` value: MethodError(OwnedErrorName("org.freedesktop.DBus.Error.ServiceUnknown"), Some("The name org.regolith.Trawl was not provided by any .service files"), Msg { type: Error, serial: 3, sender: UniqueName("org.freedesktop.DBus"), reply-serial: 9, body: Signature("s"), fds: [] })

---- query stdout ----

thread 'query' panicked at trawldb/tests/common.rs:68:29:
called `Result::unwrap()` on an `Err` value: MethodError(OwnedErrorName("org.freedesktop.DBus.Error.ServiceUnknown"), Some("The name org.regolith.Trawl was not provided by any .service files"), Msg { type: Error, serial: 3, sender: UniqueName("org.freedesktop.DBus"), reply-serial: 11, body: Signature("s"), fds: [] })

---- load stdout ----

thread 'load' panicked at trawldb/tests/common.rs:68:29:
called `Result::unwrap()` on an `Err` value: MethodError(OwnedErrorName("org.freedesktop.DBus.Error.ServiceUnknown"), Some("The name org.regolith.Trawl was not provided by any .service files"), Msg { type: Error, serial: 3, sender: UniqueName("org.freedesktop.DBus"), reply-serial: 12, body: Signature("s"), fds: [] })

---- merge stdout ----

thread 'merge' panicked at trawldb/tests/common.rs:68:29:
called `Result::unwrap()` on an `Err` value: MethodError(OwnedErrorName("org.freedesktop.DBus.Error.ServiceUnknown"), Some("The name org.regolith.Trawl was not provided by any .service files"), Msg { type: Error, serial: 3, sender: UniqueName("org.freedesktop.DBus"), reply-serial: 13, body: Signature("s"), fds: [] })

---- filename stdout ----

thread 'filename' panicked at trawldb/tests/common.rs:68:29:
called `Result::unwrap()` on an `Err` value: MethodError(OwnedErrorName("org.freedesktop.DBus.Error.ServiceUnknown"), Some("The name org.regolith.Trawl was not provided by any .service files"), Msg { type: Error, serial: 3, sender: UniqueName("org.freedesktop.DBus"), reply-serial: 14, body: Signature("s"), fds: [] })

---- query_all stdout ----

thread 'query_all' panicked at trawldb/tests/common.rs:68:29:
called `Result::unwrap()` on an `Err` value: MethodError(OwnedErrorName("org.freedesktop.DBus.Error.ServiceUnknown"), Some("The name org.regolith.Trawl was not provided by any .service files"), Msg { type: Error, serial: 3, sender: UniqueName("org.freedesktop.DBus"), reply-serial: 10, body: Signature("s"), fds: [] })


failures:
    clear
    edit
    filename
    load
    merge
    query
    query_all

test result: FAILED. 0 passed; 7 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.03s

error: test failed, to rerun pass `-p trawldb --test integration_tests`

```
So I asked the author of himself:
![image](https://github.com/user-attachments/assets/ead3aa5b-1657-4096-88bd-d1f61b1e4b7a)

Is there a way to get this right in nix derivations?
