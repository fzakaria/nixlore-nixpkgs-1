From: "josephst" <josephst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntpd-rs: fix darwin build
Date: Tue, 14 May 2024 18:56:25 +0000
Message-ID: <311482.c2110930925@nixpkgs.nixlore.dev>
In-Reply-To: <311482@nixpkgs.nixlore.dev>
References: <311482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311482#issuecomment-2110930925
X-GitHub-Login: josephst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 311482` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- ntpd-rs
- ntpd-rs.man

Failing portion of build output:
```
ntpd-rs> failures:
ntpd-rs>
ntpd-rs> ---- interface::tests::find_interface_ipv6 stdout ----
ntpd-rs> thread 'interface::tests::find_interface_ipv6' panicked at ntp-udp/src/interface.rs:213:60:
ntpd-rs> called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }
ntpd-rs>
ntpd-rs> ---- interface::tests::find_interface stdout ----
ntpd-rs> thread 'interface::tests::find_interface' panicked at ntp-udp/src/interface.rs:205:66:
ntpd-rs> called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }
ntpd-rs> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
ntpd-rs>
ntpd-rs> ---- socket::tests::test_server_basic_ipv6 stdout ----
ntpd-rs> thread 'socket::tests::test_server_basic_ipv6' panicked at ntp-udp/src/socket.rs:458:14:
ntpd-rs> called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }
ntpd-rs>
ntpd-rs> ---- socket::tests::test_server_basic_ipv4 stdout ----
ntpd-rs> thread 'socket::tests::test_server_basic_ipv4' panicked at ntp-udp/src/socket.rs:432:14:
ntpd-rs> called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }
ntpd-rs>
ntpd-rs> ---- socket::tests::test_client_basic_ipv6 stdout ----
ntpd-rs> thread 'socket::tests::test_client_basic_ipv6' panicked at ntp-udp/src/socket.rs:406:10:
ntpd-rs> called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }
ntpd-rs>
ntpd-rs> ---- socket::tests::test_client_basic_ipv4 stdout ----
ntpd-rs> thread 'socket::tests::test_client_basic_ipv4' panicked at ntp-udp/src/socket.rs:377:10:
ntpd-rs> called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }
ntpd-rs>
ntpd-rs> ---- socket::tests::timestamping_reasonable_so_timestamp stdout ----
ntpd-rs> thread 'socket::tests::timestamping_reasonable_so_timestamp' panicked at ntp-udp/src/socket.rs:486:10:
ntpd-rs> called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }
ntpd-rs>
ntpd-rs>
ntpd-rs> failures:
ntpd-rs>     interface::tests::find_interface
ntpd-rs>     interface::tests::find_interface_ipv6
ntpd-rs>     socket::tests::test_client_basic_ipv4
ntpd-rs>     socket::tests::test_client_basic_ipv6
ntpd-rs>     socket::tests::test_server_basic_ipv4
ntpd-rs>     socket::tests::test_server_basic_ipv6
ntpd-rs>     socket::tests::timestamping_reasonable_so_timestamp
ntpd-rs>
ntpd-rs> test result: FAILED. 2 passed; 7 failed; 1 ignored; 0 measured; 0 filtered out; finished in 0.00s
ntpd-rs>
ntpd-rs> error: test failed, to rerun pass `-p ntp-udp --lib`
```
