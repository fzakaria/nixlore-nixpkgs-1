From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nixosTests.nixos-test-driver
Date: Thu, 23 May 2024 11:57:59 +0000
Message-ID: <313962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313962
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

1. nix-build -A nixosTests.nixos-test-driver

### Build log

![image](https://github.com/NixOS/nixpkgs/assets/5861043/967cdfdf-d94d-47c2-aef9-58c577e1f04d)

Logs: https://termbin.com/5wfj

```
 > build/lib/test_driver/logger.py:230:21: UP037 [*] Remove quotes from type annotation
       > test_driver/logger.py:230:21: UP037 [*] Remove quotes from type annotation
       > Found 2 errors.
```

### Additional context

I'm out of context on this. This seems too fundamental to be broken. It is breaking all NixOS tests?

> nix build .#k3s.passthru.tests.single-node
Nginx test also fails the same.

I could not build using:
> nix build .#nixosTests.nixos-test-driver
> nix build .#nixos-test-driver

![image](https://github.com/NixOS/nixpkgs/assets/5861043/daafc887-ec53-4954-88a9-b3f47c7ff270)

### Notify maintainers

CC @wegank

Update: Bisect answer was #313870

---
GitHub: https://github.com/NixOS/nixpkgs/issues/313962
