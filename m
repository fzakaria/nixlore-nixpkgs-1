From: "blakesmith" <blakesmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gotosocial: 0.17.4 -> 0.18.1
Date: Sun, 23 Feb 2025 16:24:09 +0000
Message-ID: <384538.r2635662468@nixpkgs.nixlore.dev>
In-Reply-To: <384538@nixpkgs.nixlore.dev>
References: <384538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384538#pullrequestreview-2635662468
X-GitHub-Login: blakesmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tests look good:
```
$ nix run '.#nixosTests.gotosocial.driver'
...
(finished: waiting for success: curl -sS -f http://localhost:8081/nodeinfo/2.0 | jq '.usage.users.total' | grep -q '^1$', in 0.09 seconds)
(finished: run the VM test script, in 33.03 seconds)
test script finished in 33.12s
cleanup
kill machine (pid 343173)
qemu-system-x86_64: terminating on signal 15 from pid 285916 (/nix/store/26yi95240650jxp5dj78xzch70i1kzlz-python3-3.12.9/bin/python3.12)
kill vlan (pid 343171)
(finished: cleanup, in 0.01 seconds)
```

Thank you for the update!

Reviewed-by: blakesmith <blakesmith@users.noreply.github.com>
