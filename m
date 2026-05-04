From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: add doc & test for listen to all interfaces
Date: Mon, 04 May 2026 13:53:43 +0000
Message-ID: <347823.r4220631413@nixpkgs.nixlore.dev>
In-Reply-To: <347823@nixpkgs.nixlore.dev>
References: <347823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347823#pullrequestreview-4220631413
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Code changes LGTM

The test failure seems unrelated to this PR and appears to be an OOM error. @dotlambda are you aware of this?

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 347823 --additional-package immich.tests`
Commit: `7a6fc2e0e7b540ea97d050acce72974b182446b1`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- immich.tests.immich

  :white_check_mark: 1 package built:

- immich.tests.immich-vectorchord-reindex

---

Error logs: `x86_64-linux`

immich.tests.immich
<pre>  File &quot;/nix/store/r9l7vhnirdi1b2nzzbxmsxpw4l7jvgvy-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/machine/__init__.py&quot;, line 110, in retry
    if fn(False):
       ~~^^^^^^^
  File &quot;/nix/store/r9l7vhnirdi1b2nzzbxmsxpw4l7jvgvy-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/machine/__init__.py&quot;, line 481, in check_success
    status, output = self.execute(command, timeout=timeout)
                     ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/r9l7vhnirdi1b2nzzbxmsxpw4l7jvgvy-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/machine/__init__.py&quot;, line 623, in execute
    return self._execute(
           ~~~~~~~~~~~~~^
        command=command,
        ^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        timeout=timeout,
        ^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/r9l7vhnirdi1b2nzzbxmsxpw4l7jvgvy-nixos-test-driver-1.1/lib/python3.13/site-packages/test_driver/machine/__init__.py&quot;, line 906, in _execute
    self.shell.send(b&quot;echo ${PIPESTATUS[0]}\n&quot;)
    ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^
BrokenPipeError: [Errno 32] Broken pipe</pre>

Reviewed-by: diogotcorreia <diogotcorreia@users.noreply.github.com>
