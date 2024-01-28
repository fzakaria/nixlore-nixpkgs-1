From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbovnc: 3.1 -> 3.1.1
Date: Sun, 28 Jan 2024 17:09:17 +0000
Message-ID: <284546.r1847592369@nixpkgs.nixlore.dev>
In-Reply-To: <284546@nixpkgs.nixlore.dev>
References: <284546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284546#pullrequestreview-1847592369
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Changelog is good, but VM tests are failing:

* https://logs.ofborg.org/?key=nixos/nixpkgs.284546&attempt_id=57ee7098-ff5c-4457-9324-f40fbf20d04b

```
machine: must succeed: cat /tmp/glxgears-should-fail.stderr
(finished: must succeed: cat /tmp/glxgears-should-fail.stderr, in 0.02 seconds)
Test "Ensure bad driver path makes glxgears fail" failed with error: "termination check (pidof glxgears) triggered without command succeeding (grep 'libGL error: failed to load driver: swrast' /tmp/glxgears-should-fail.stderr); details: Contents of /tmp/glxgears-should-fail.stderr:
MESA-LOADER: failed to open zink: /nonexistent/zink_dri.so: cannot open shared object file: No such file or directory (search paths /nonexistent, suffix _dri)
failed to load driver: zink
MESA-LOADER: failed to open swrast: /nonexistent/swrast_dri.so: cannot open shared object file: No such file or directory (search paths /nonexistent, suffix _dri)
failed to load driver: swrast
"
cleanup
```

They passed in the last upgrade:

* https://github.com/NixOS/nixpkgs/pull/273227/checks?check_run_id=19485082748
