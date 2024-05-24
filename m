From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libcxx: `error: no member named 'aligned_alloc' in the global namespace` on x86_64-darwin
Date: Fri, 24 May 2024 03:01:35 +0000
Message-ID: <314160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/314160
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

This looks like a nixpkgs-wide global toolchain issue, while building multi packages on x86_64-darwin.

- https://github.com/NixOS/nixpkgs/issues/272156
- https://github.com/NixOS/nixpkgs/pull/305559#issuecomment-2080434797
- https://github.com/NixOS/nixpkgs/issues/296141

There's some different solution now:

- https://github.com/NixOS/nixpkgs/blob/d70d9425f49f9aba3c49e2c389fe6d42bac8c5b0/pkgs/development/tools/analysis/snyk/default.nix#L20-L22
- https://github.com/NixOS/nixpkgs/pull/272247
    https://github.com/NixOS/nixpkgs/blob/a30869a058b160702a732b9dca74abe52f8afb7f/pkgs/top-level/all-packages.nix#L39315
- https://github.com/NixOS/nixpkgs/pull/270065/files
 
 
 
 https://github.com/NixOS/nixpkgs/blob/b016575818f24db9c33c43546ec978f4582ce5a5/pkgs/tools/security/hashcat/default.nix#L23-L30
- https://github.com/NixOS/nixpkgs/pull/310932#issuecomment-2106349779
    ```nix
    overrideSDK stdenv {
      darwinMinVersion = "10.15";
      darwinSdkVersion = "11.0";
    }
    ```

We should make this toolchain more usable out of the box rather than having to fix it individually for each package.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/314160
