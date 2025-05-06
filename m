From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] k3s: update to latest versions
Date: Tue, 06 May 2025 06:11:53 +0000
Message-ID: <404341.c2853384868@nixpkgs.nixlore.dev>
In-Reply-To: <404341@nixpkgs.nixlore.dev>
References: <404341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404341#issuecomment-2853384868
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just run the tests for `k3s_1_30` on `aarch64-linux`. All tests pass, including `airgap-images`:

> test script finished in 38.94s
cleanup
kill machine (pid 9)
qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/gbml27jdc722w5srjw6mw28v08wi0xbf-python3-3.12.10/bin/python3.12)
kill vlan (pid 7)
(finished: cleanup, in 0.03 seconds)
/nix/store/62mqwkf7hc0k2xk2whf6909x6xkcaqc8-vm-test-run-k3s-1.30.12+k3s1-airgap-images

However, maybe we should raise (or even completely remove) the timeout of 120s to import container images? Looks like it causes the test to fail on slower hardware.
