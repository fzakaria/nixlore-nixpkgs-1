From: "pdietl" <pdietl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "patchelf: wrong ELF type" messages from audit-tmpdir.sh setup hook when building
Date: Thu, 15 Aug 2024 23:07:17 +0000
Message-ID: <334969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334969
X-GitHub-Login: pdietl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here https://github.com/NixOS/nixpkgs/blob/db16f389ab62c59e0a3a4dc41e90205e77fece19/pkgs/build-support/setup-hooks/audit-tmpdir.sh#L22-L27 it checks for a file being an ELF file, but it does not check if it is the correct type of ELF file. `patchelf` only works on executables and dynamic libraries. https://github.com/NixOS/patchelf/blob/a0f54334df36770b335c051e540ba40afcbf8378/src/patchelf.cc#L281
If one's package contains object files or static libraries, then the build is filled with lots of `patchelf: wrong ELF type`.

I think this can be solved by making a new function that works just like `isELF`, but also reads the `type` header entry and skips those that are not `DYN` or `EXEC`.

I'm happy to make a PR to create such a function if that sounds reasonable.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/334969
