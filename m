From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] akkuPackages.machine-code: remove all-a64.sps test
Date: Wed, 11 Sep 2024 14:01:29 +0000
Message-ID: <341198.patch.ff1ae848ec6c@nixpkgs.nixlore.dev>
In-Reply-To: <341198@nixpkgs.nixlore.dev>
References: <341198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341198/commits/ff1ae848ec6c48b7cb479eda6f2fddd5fa88959c
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- remove 'tests/all-a64.sps' - test iterates over range of instructions
and outputs each result into logs - more than 20 millions lines total.
Build on hydra fails with 'Log limit exceeded'
---
 pkgs/tools/package-management/akku/overrides.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/tools/package-management/akku/overrides.nix b/pkgs/tools/package-management/akku/overrides.nix
index 8617a3bdb5fc..8b814e3a9a76 100644
--- a/pkgs/tools/package-management/akku/overrides.nix
+++ b/pkgs/tools/package-management/akku/overrides.nix
@@ -49,6 +49,13 @@ in
     (pkg: old: removeAttrs old [ "unpackPhase" ])
   ];
 
+  machine-code = pkg: old: {
+    # fails on hydra with 'Log limit exceeded'
+    postPatch = ''
+      rm tests/all-a64.sps
+    '';
+  };
+
   # circular dependency on wak-trc-testing !?
   wak-foof-loop = skipTests;
 
