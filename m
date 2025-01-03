From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: irods
Date: Fri, 03 Jan 2025 02:05:27 +0000
Message-ID: <370452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370452
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The various pins here are causing issues: `avro-cpp` was updated to a new version that doesn’t work with LLVM 13, but `nanodbc` is broken with new LLVMs due to an upstream issue; LLVM 16 manages to hit the Goldilocks zone, but then the `irods` build fails because its overridden old `spdlog`’s API isn’t right somehow (perhaps related to my https://github.com/NixOS/nixpkgs/commit/de2b823046fc0219a63193f38123bebefe9cd4c3?). Not sure if there is a good solution here; ideally we would patch `irods` for newer versions of stuff rather than having to get into the weeds of maintaining a forked ecosystem with pinned old versions of everything that inevitably conflict with other updates.

cc @bzizou

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370452
