From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deno: 2.3.5 -> 2.3.6, fix tests
Date: Tue, 17 Jun 2025 10:44:15 +0000
Message-ID: <416177.c2979868003@nixpkgs.nixlore.dev>
In-Reply-To: <416177@nixpkgs.nixlore.dev>
References: <416177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416177#issuecomment-2979868003
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for the failure logs:

`nix log /nix/store/b7sv6sfgj7y2w7jwlynp8aydv8ys5067-deno-2.3.6.drv`:
```
[serve_test 011.58] Listening on http://0.0.0.0:4511/ (http://localhost:4511/)
[serve_test 011.59] Deno.HttpServer is not thenable ... ok (2ms)
[serve_test 011.61] httpServerUnixDomainSocket ... ok (17ms)
[serve_test 011.62] httpServerVsockSocket ... FAILED (10ms)
[serve_test 011.64] handleServeCallbackReturn ... ok (25ms)
[serve_test 011.66] Exception in onError while handling exception TypeError: Return value from onError handler must be a response or a promise resolving to a response
[serve_test 011.66]     at mapped (ext:deno_http/00_serve.ts:414:17)
[serve_test 011.66]     at eventLoopTick (ext:core/01_core.js:178:7)
[serve_test 011.66] handleServeErrorCallbackReturn ... ok (13ms)
[serve_test 011.66] gzipFlushResponseStream ...
[serve_test 011.66] ------- output -------
[serve_test 011.66] Starting server 4511
[serve_test 012.73] ----- output end -----
[serve_test 012.73] gzipFlushResponseStream ... ok (1s)
[serve_test 012.73] HTTP Server test (error on non-unix platform) ... ignored (0ms)
[serve_test 012.73] onListen callback gets 0.0.0.0 hostname as is ... ok (0ms)
[serve_test 015.73] AbortSignal aborted when request is cancelled ... ok (3s)
[serve_test 015.84] AbortSignal event aborted when request is cancelled ... ok (102ms)
[serve_test 015.88] httpServerWebSocketInspectRequest ... ok (47ms)
[serve_test 016.09] req.body.getReader().read() throws the error with reasonable error message ... ok (207ms)
[serve_test 016.10] httpServerVsockWebSocketUpgrade ... FAILED (6ms)
[serve_test 016.11]
[serve_test 016.11]  ERRORS
[serve_test 016.11]
[serve_test 016.11] httpServerVsockSocket => ./tests/unit/serve_test.ts:4061:6
[serve_test 016.11] error: Error: Address family not supported by protocol (os error 97)
[serve_test 016.11]     await using server = Deno.serve(
[serve_test 016.11]                               ^
[serve_test 016.11]     at listen (ext:deno_net/01_net.js:603:43)
[serve_test 016.11]     at serveInner (ext:deno_http/00_serve.ts:642:22)
[serve_test 016.11]     at Object.serve (ext:deno_http/00_serve.ts:615:10)
[serve_test 016.11]     at httpServerVsockSocket (file:///build/source/tests/unit/serve_test.ts:4069:31)
[serve_test 016.11]
[serve_test 016.11] httpServerVsockWebSocketUpgrade => ./tests/unit/serve_test.ts:4432:6
[serve_test 016.11] error: Error: Address family not supported by protocol (os error 97)
[serve_test 016.11]     await using server = Deno.serve(
[serve_test 016.11]                               ^
[serve_test 016.11]     at listen (ext:deno_net/01_net.js:603:43)
[serve_test 016.11]     at serveInner (ext:deno_http/00_serve.ts:642:22)
[serve_test 016.11]     at Object.serve (ext:deno_http/00_serve.ts:615:10)
[serve_test 016.11]     at httpServerVsockWebSocketUpgrade (file:///build/source/tests/unit/serve_test.ts:4442:31)
[serve_test 016.11]
[serve_test 016.11]  FAILURES
[serve_test 016.11]
[serve_test 016.11] httpServerVsockSocket => ./tests/unit/serve_test.ts:4061:6
[serve_test 016.11] httpServerVsockWebSocketUpgrade => ./tests/unit/serve_test.ts:4432:6
[serve_test 016.11]
[serve_test 016.11] FAILED | 158 passed | 2 failed | 2 ignored (12s)
[serve_test 016.11]
[serve_test 016.12] error: Test failed

thread 'js_unit_tests::serve_test' panicked at tests/integration/js_unit_tests.rs:230:3:
assertion `left == right` failed: Deno should have exited cleanly
  left: Some(0)
 right: Some(1)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace


failures:
    js_unit_tests::serve_test

test result: FAILED. 813 passed; 1 failed; 10 ignored; 0 measured; 14 filtered out; finished in 50.22s

error: test failed, to rerun pass `-p cli_tests --test integration_tests`
```


To be clear these builds ran on my arch machine but it has sandbox enabled & build agents.

Running `cat /proc/net/vsock` on that machine (and also on my nixos box) gets nothing.

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/networking/vwifi.nix#L159-L161

Probably easiest to skip all vsock related tests.

---

`nix log /nix/store/4r5ycdi4j0fh5zl5zah0x1lvs4r20hkg-denort-2.3.6.drv`:
```
   Compiling deno_runtime v0.215.0 (/build/source/runtime)
warning: unused variable: `metrics_enabled`
  --> runtime/tokio_util.rs:62:3
   |
62 |   metrics_enabled: bool,
   |   ^^^^^^^^^^^^^^^ help: if this is intentional, prefix it with an underscore: `_metrics_enabled`
   |
   = note: `#[warn(unused_variables)]` on by default

warning: `deno_runtime` (lib) generated 1 warning
   Compiling deno_snapshots v0.22.0 (/build/source/cli/snapshot)
   Compiling denort v2.3.6 (/build/source/cli/rt)
    Finished `release` profile [optimized + debuginfo] target(s) in 10m 11s
/build/source
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
buildPhase completed in 10 minutes 13 seconds
Running phase: checkPhase
Executing cargoCheckHook
/build/source/cli/rt /build/source
cargoCheckHook flags: -j 32 --profile release --target x86_64-unknown-linux-gnu --offline --test integration_tests -- --skip=check::ts_no_recheck_on_redirect --skip=js_unit_tests::quic_test --skip=js_unit_tests::net_test --skip=node_unit_tests>
error: no test target named `integration_tests`.
Available test targets:
    integration
```

I may be being stupid here but I can't for the life of me find where the "denort" derivation comes from.....
If there's another package doing an override to get a `denort` build we should probably not delete it in the main `deno` build, maybe put it into a separate output.
