From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: npm Prefetcher hangs with old lockfiles
Date: Sat, 11 Nov 2023 09:39:24 +0000
Message-ID: <266825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266825
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Lily and I talked about this in Matrix, this is the requested issue.
Basically it all narrows down to this package lock: https://github.com/dasJ/broken-npm-test

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build it
2. See it hangs forever
3. Update lock
4. See it works

### Expected behavior

It should either give an error or just work.

### Additional context

> frontend-npm-deps> [2023-11-10T23:15:37Z DEBUG isahc::handler] Could not resolve host: 16.0.0-beta.8

https://github.com/dasJ/broken-npm-test/blob/8c6d8ed9b180a66a81b133f68bf467e12bcbe3be/package-lock.json#L2817

https://docs.npmjs.com/cli/v10/using-npm/package-spec#aliases

If it helps narrowing the npm version down, the package-lock.json was created in September of 2020 and was last changed in September of 2021.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/266825
