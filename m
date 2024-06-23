From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: arrow-cpp (staging branch)
Date: Sun, 23 Jun 2024 17:01:28 +0000
Message-ID: <322003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322003
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

At **staging** (not `master`):
1. nix build .#arrow-cpp

### Build log

```
--   Outputting build configuration summary to /build/apache-arrow-16.0.0/cpp/build/cmake_summary.json
-- Configuring done (13.8s)
CMake Error at src/arrow/CMakeLists.txt:592 (target_link_libraries):
  Target "arrow_util" links to:

    LZ4::lz4

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.
```
Full log: https://termbin.com/i0tg

### Additional context

(I've opened this to log or look after a solution for this.)

* For debug purposes, reverting #318512 fixes `arrow-cpp` build.

### Notify maintainers

CC @tobim @veprbl @cpcloud

---
GitHub: https://github.com/NixOS/nixpkgs/issues/322003
