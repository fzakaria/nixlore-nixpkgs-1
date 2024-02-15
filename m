From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_lemmy-{server,ui}:_0.18.5_=E2=86=92_0.19.1?=
Date: Thu, 15 Feb 2024 20:10:43 +0000
Message-ID: <274794.c1947224791@nixpkgs.nixlore.dev>
In-Reply-To: <274794@nixpkgs.nixlore.dev>
References: <274794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274794#issuecomment-1947224791
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arjan-s Well at least it leads to the issue that I linked. If I fix the issue of config file not found, I get this error:

```
running 2 tests
test scheduled_tasks::tests::test_nodeinfo ... ignored
test session_middleware::tests::test_session_auth ... FAILED

failures:

---- session_middleware::tests::test_session_auth stdout ----
thread 'session_middleware::tests::test_session_auth' panicked at crates/db_schema/src/utils.rs:281:56:
Error connecting to postgres://lemmy:password@localhost:5432/lemmy: connection to server at "localhost" (127.0.0.1), port 5432 failed: Connection refused
        Is the server running on that host and accepting TCP/IP connections?
```

The fix for config file not found, add the following to the ./lemmy/server.nix, inside buildRustPackage:
```
  LEMMY_CONFIG_LOCATION = "${src}/config/config.hjson";
```
