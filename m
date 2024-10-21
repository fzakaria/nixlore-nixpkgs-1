From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages: Fix and document the removal of the local `.overrideAttrs` attribute
Date: Mon, 21 Oct 2024 21:42:42 +0000
Message-ID: <350127.c2427792406@nixpkgs.nixlore.dev>
In-Reply-To: <350127@nixpkgs.nixlore.dev>
References: <350127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350127#issuecomment-2427792406
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change fixes the eval failures for that attribute for me. Thank you!

But I'm afraid I found another eval failure:

```
$ nix-instantiate -A python3Packages.scikit-image.tests.all-tests
error: attribute 'override' missing
       at /tmp/z/nixpkgs/pkgs/development/python-modules/scikit-image/default.nix:160:19:
          159|     passthru.tests = {
          160|       all-tests = self.override { doCheck = true; };
             |                   ^
          161|     };
```

It bisects down to the same 58bfe741230877e32be930a581bd2f89980b40d5 `buildPython*: Deprecate and remove (buildPython* { ... }).override`. Worth fixing it as well?
