From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mim_solvers: fix build
Date: Thu, 19 Dec 2024 14:19:51 +0000
Message-ID: <365910.r2514913929@nixpkgs.nixlore.dev>
In-Reply-To: <365910@nixpkgs.nixlore.dev>
References: <365910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365910#pullrequestreview-2514913929
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This test works for me on the current master, but broke on hydra: https://hydra.nixos.org/build/282241550/log/tail. On that failure, it seems that the assert fails on 550 != 1700. `pytest.approx` will not fix this:
```python
>>> pytest.approx(550) == 1700
False
```
I don't know, maybe it would be easier to remove that assert, or this whole flaky test.
