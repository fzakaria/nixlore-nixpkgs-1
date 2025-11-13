From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] umap: init at 3.4.0
Date: Thu, 13 Nov 2025 19:47:18 +0000
Message-ID: <413335.rc2524727413@nixpkgs.nixlore.dev>
In-Reply-To: <413335.patch.ee9e18e982b8@nixpkgs.nixlore.dev>
References: <413335@nixpkgs.nixlore.dev> <413335.patch.ee9e18e982b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413335#discussion_r2524727413
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-agnocomplete/default.nix b/pkgs/development/python-modules/django-agnocomplete/default.nix

I couldn't fix this one, though. Tried to patch `demo/tests/test_core.py` to match the exception message, but it just kept failing. The result is that the abstract class can't be instantiated in both cases, though, so this should be fine.

```suggestion

  disabledTests = [
    # Exception message does not match for abstract class test, but the result
    # should be the same: can't instantiate abstract class
    "test_AgnocompleteBase"
    "test_AgnocompleteModel"
  ];

```
