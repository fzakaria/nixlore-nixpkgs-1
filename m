From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-synapse: 1.131.0 -> 1.132.0
Date: Thu, 19 Jun 2025 00:34:02 +0000
Message-ID: <417990.c2986134005@nixpkgs.nixlore.dev>
In-Reply-To: <417990@nixpkgs.nixlore.dev>
References: <417990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417990#issuecomment-2986134005
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 417990`
Commit: `83ef4fc3871086eb93bebd10adcf2a7cdd3c3f97`

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- nixos-install-tools

  :white_check_mark: 13 packages built:

- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-ldap3
- matrix-synapse-plugins.matrix-synapse-ldap3.dist
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam.dist
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider.dist
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth.dist
- matrix-synapse-plugins.synapse-http-antispam
- matrix-synapse-plugins.synapse-http-antispam.dist
- matrix-synapse-unwrapped
- matrix-synapse-unwrapped.dist

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- nixos-install-tools

  :x: 13 packages failed to build:

- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-ldap3
- matrix-synapse-plugins.matrix-synapse-ldap3.dist
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam.dist
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider.dist
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth.dist
- matrix-synapse-plugins.synapse-http-antispam
- matrix-synapse-plugins.synapse-http-antispam.dist
- matrix-synapse-unwrapped
- matrix-synapse-unwrapped.dist

---

Error logs: `aarch64-linux`

matrix-synapse-unwrapped
<pre>  File "/nix/store/laagvlyfad27kp38y4lz0zkm5ji1ck0s-python3.13-twisted-24.11.0/lib/python3.13/site-packages/twisted/internet/defer.py", line 1088, in _runCallbacks
    current.result = callback(  # type: ignore[misc]
  File "/build/source/tests/server.py", line 771, in <lambda>
    d.addCallback(lambda x: function(*args, **kwargs))
  File "/nix/store/laagvlyfad27kp38y4lz0zkm5ji1ck0s-python3.13-twisted-24.11.0/lib/python3.13/site-packages/twisted/enterprise/adbapi.py", line 282, in _runWithConnection
    result = func(conn, *args, **kw)
  File "/nix/store/k4pfvyj69jabbylklcvs7mdzpyby8bri-matrix-synapse-1.132.0/lib/python3.13/site-packages/synapse/storage/database.py", line 1000, in inner_func
    str(curr_context), parent_context=parent_context
  File "/nix/store/k4pfvyj69jabbylklcvs7mdzpyby8bri-matrix-synapse-1.132.0/lib/python3.13/site-packages/synapse/logging/context.py", line 243, in __str__
    def __str__(self) -> str:
  File "/build/source/tests/utils.py", line 424, in handle_timeout
    raise TestTimeout(self.error_message)
tests.utils.TestTimeout: Test timed out after 5s

tests.handlers.test_worker_lock.WorkerLockTestCase.test_lock_contention
-------------------------------------------------------------------------------
Ran 4108 tests in 2484.540s

FAILED (skips=168, failures=1, successes=3939)</pre>
