From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.blosc2: torch is not used when testing wheels
Date: Tue, 18 Feb 2025 20:02:47 +0000
Message-ID: <382961.c2666818236@nixpkgs.nixlore.dev>
In-Reply-To: <382961@nixpkgs.nixlore.dev>
References: <382961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382961#issuecomment-2666818236
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a point of note - it's not that torch is "not used" in the tests - it's that upstream doesn't _require_ torch when testing wheels.

If you look at the tests before this change:

https://hydra.nixos.org/build/290059181

```
tests/test_tensor.py .............sss.........ss....                     [ 98%]
...
========= 3580 passed, 5 skipped, 7382 deselected in 164.26s (0:02:44) =========
```

and after:

https://hydra.nixos.org/build/290140515

```
tests/test_tensor.py ..........ssssss.........ssss..                     [ 98%]
...
========= 3575 passed, 10 skipped, 7382 deselected in 88.63s (0:01:28) =========
```

So 5 extra tests in `test_tensor.py` are now getting skipped.

Now, there may be _other_ reasons not to depend on torch for the tests, but that it's not being used isn't one.
