From: "ehamberg" <ehamberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meli: 0.8.7 -> 0.8.8
Date: Wed, 20 Nov 2024 07:51:02 +0000
Message-ID: <357356.c2487782307@nixpkgs.nixlore.dev>
In-Reply-To: <357356@nixpkgs.nixlore.dev>
References: <357356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357356#issuecomment-2487782307
X-GitHub-Login: ehamberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following test fails on Darwin, so I removed Darwin from the `platforms` list again for now, since a test failure in fd locking sounds a bit scary.
```
---- utils::tests::test_fd_locks stdout ----
thread 'utils::tests::test_fd_locks' panicked at melib/src/utils/tests.rs:309:10:
called `Result::unwrap_err()` on an `Ok` value: FileLock(File { fd: 11, path: "/private/tmp/nix-build-meli-0.8.8.drv-0/.tmpbQ6yBc/test.txt", read: true, write: true })
```

(Reported here: https://git.meli-email.org/meli/meli/issues/522)
