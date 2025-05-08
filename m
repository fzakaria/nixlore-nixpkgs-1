From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fixing `.override` interface stability
Date: Thu, 08 May 2025 11:09:48 +0000
Message-ID: <404946.c2862659554@nixpkgs.nixlore.dev>
In-Reply-To: <404946@nixpkgs.nixlore.dev>
References: <404946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404946#issuecomment-2862659554
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> User facing _applications_ may go in `pkgs` instead of `python3Package`, since they will never be `import`'ed by other python modules. Libraries on the other hand must go in `python3Packages` to be made available for every interpreter.

Hm. I am aware of this pattern, however I am not 100% sure if this is a pattern that we should encourage.

1) Due to python's general "we are all consenting adults" approach, it is (in my experience) quite common for experienced users to want to directly import code from python "applications" (rather than serializing the arguments to command line arguments and invoking the application as a subprocess). Additionally, python applications quite often offer plugin/extension mechanisms, which just end up importing user supplied code.

2) This pattern hard codes a specific instance of python. Consider the case, where the user wants to use this package with a different python instance (not even necessarily a different version of python, but possibly python with some patches applied or with enabled optimizations).

    With this pattern, you have to either overlay the whole nixpkgs instance, globally replacing `python3` (and end up rebuilding half the world), or to do stuff like
    ```nix
    myPython3Packages.callPackage "${nixpkgs}/pkgs/by-name/ba/bar/package.nix" {}
    ```
    which is problematic for a bunch of different reasons.

Also, regarding your grep `python3Packages.callPackage` and `buildPythonApplication` samples. I am not sure that this is a fair indication of the popularity/prevalence of this pattern. For example, compare
```sh
rg python3Packages.callPackage pkgs/top-level/all-packages.nix | wc -l
134
```
and
```sh
rg toPythonApplication pkgs/top-level/all-packages.nix | wc -l
308
```

It feels to me, that (at least for packages directly available on `pypi`) it makes more sense to create a derivation via `python-packages.nix` and then expose it in `all-packages.nix` via `toPythonApplication` or similar, if it is a standalone package.

---

P.S. Is there some prior discussion where this pattern was discussed and accepted as desirable?
