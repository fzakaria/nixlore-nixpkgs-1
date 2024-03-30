From: "Qusic" <Qusic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hydra build failure: python310Packages.requests-unixsocket
Date: Sat, 30 Mar 2024 14:53:32 +0000
Message-ID: <300253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300253
X-GitHub-Login: Qusic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*Removed issue template as it's a somewhat different case.*

I found that `qemu_full` is failing on [hydra](https://hydra.nixos.org/build/254441706) due to cached test failure from [python310Packages.requests-unixsocket](https://hydra.nixos.org/build/254312738/nixlog/322) and decided to take a look.
However I cannot reproduce it locally:

```
$ nix build --rebuild -L nixpkgs#python310Packages.requests-unixsocket
# omitted build log for brevity
python3.10-requests-unixsocket> Running phase: pytestCheckPhase
python3.10-requests-unixsocket> Executing pytestCheckPhase
python3.10-requests-unixsocket> ============================= test session starts ==============================
python3.10-requests-unixsocket> platform linux -- Python 3.10.14, pytest-8.0.2, pluggy-1.4.0
python3.10-requests-unixsocket> rootdir: /build/requests-unixsocket-0.3.0
python3.10-requests-unixsocket> configfile: pytest.ini
python3.10-requests-unixsocket> collected 5 items                                                              
python3.10-requests-unixsocket> requests_unixsocket/tests/test_requests_unixsocket.py .....              [100%]
python3.10-requests-unixsocket> ============================== 5 passed in 0.10s ===============================
python3.10-requests-unixsocket> Finished executing pytestCheckPhase
python3.10-requests-unixsocket> Running phase: pytestcachePhase
python3.10-requests-unixsocket> Running phase: pytestRemoveBytecodePhase
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/300253
