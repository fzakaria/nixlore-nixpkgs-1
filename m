From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: 18.2.0 -> 18.2.1
Date: Mon, 29 Jan 2024 21:24:00 +0000
Message-ID: <281474.r1849799386@nixpkgs.nixlore.dev>
In-Reply-To: <281474@nixpkgs.nixlore.dev>
References: <281474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281474#pullrequestreview-1849799386
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changelog looks good, ofborg is happy (ran NixOS tests).

What's not working is `aarch64-linux`:

* https://github.com/NixOS/nixpkgs/pull/281474/checks?check_run_id=20962544866
  * https://logs.ofborg.org/?key=nixos/nixpkgs.281474&attempt_id=b319f27e-113e-4d5c-a345-f35b91343f94
* It worked for the 18.2.0 PR: https://github.com/NixOS/nixpkgs/pull/281858/checks?check_run_id=20823371445

The Python library `watchfiles-0.21.0` seems to timeout in a test on this architecture:

```
error: builder for '/nix/store/kgy19r4gl6bcg1jjla9rvwlpgcfw77qj-python3.10-watchfiles-0.21.0.drv' failed with exit code 1;
       last 10 log lines:
       >         path = os.getenv('WATCHFILES_TEST_PERMISSION_DENIED_PATH') or '/'
       >
       > >       RustNotify([path], False, False, 0, True, True)
       > E       Failed: Timeout >10.0s
       >
       > tests/test_rust_notify.py:317: Failed
       > =========================== short test summary info ============================
       > FAILED tests/test_rust_notify.py::test_ignore_permission_denied - Failed: Timeout >10.0s
       > ====== 1 failed, 150 passed, 2 skipped, 1 deselected in 80.39s (0:01:20) =======
       > /nix/store/in5b9lna5p97wak30r8397645akl5092-stdenv-linux/setup: line 1582: pop_var_context: head of shell_variables not a function context
```

It does seem to build on Hydra with Python 3.11: https://hydra.nixos.org/build/247427896

I don't have an `aarch64` builder so I can't easily investigate this.

I'm approving this PR under the assumption that this failure has nothing to do with Ceph.

Reviewed-by: nh2 <nh2@users.noreply.github.com>
