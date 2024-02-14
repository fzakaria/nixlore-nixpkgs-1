From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speedtest-rs: fix darwin build
Date: Wed, 14 Feb 2024 16:23:01 +0000
Message-ID: <288804.c1944170237@nixpkgs.nixlore.dev>
In-Reply-To: <288804@nixpkgs.nixlore.dev>
References: <288804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288804#issuecomment-1944170237
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you check the log? This shouldn't happen.

Sure ! Here is what I get for `x86_64-darwin`:
```
Executing cargoCheckHook
++ cargo test -j 8 --profile release --target x86_64-apple-darwin --frozen -- --test-threads=8
   Compiling speedtest-rs v0.1.5 (/private/tmp/nix-build-speedtest-rs-0.1.5.drv-1/source)
    Finished release [optimized] target(s) in 2.02s
     Running unittests src/lib.rs (target/x86_64-apple-darwin/release/deps/speedtest_rs-15c9deef790ff056)

running 12 tests
test speedtest::tests::test_construct_share_form ... ok
test distance::tests::test_distance ... ok
test speedtest::tests::test_parse_share_request_response_id ... ok
test speedtest::tests::test_share_url_hash ... ok
test speedtest_csv::tests::test_header_serialize ... ok
test speedtest_config::tests::test_parse_config_xml_83 ... ok
test speedtest_config::tests::test_parse_config_xml ... ok
test speedtest_servers_config::tests::test_parse_speedtest_servers_xml ... ok
test speedtest_servers_config::tests::test_parse_speedtest_servers_xml_with_ignore_servers ... ok
test speedtest_servers_config::tests::test_fastest_server ... ok
test speedtest::tests::test_get_configuration ... FAILED
test speedtest::tests::test_get_server_list_with_config ... FAILED

failures:

---- speedtest::tests::test_get_configuration stdout ----
thread 'speedtest::tests::test_get_configuration' panicked at /private/tmp/nix-build-speedtest-rs-0.1.5.drv-1/speedtest-rs-0.1.5-vendor.tar.gz/mockito/src/server.rs:81:10:
server should be listening
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- speedtest::tests::test_get_server_list_with_config stdout ----
thread 'speedtest::tests::test_get_server_list_with_config' panicked at /private/tmp/nix-build-speedtest-rs-0.1.5.drv-1/speedtest-rs-0.1.5-vendor.tar.gz/mockito/src/server.rs:81:10:
server should be listening


failures:
    speedtest::tests::test_get_configuration
    speedtest::tests::test_get_server_list_with_config

test result: FAILED. 10 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s
```
