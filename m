From: "Justinas Stankevicius" <justinas@justinas.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] teleport_11: mark with knownVulnerabilities
Date: Thu, 04 Jan 2024 21:57:06 +0000
Message-ID: <278787.patch.b545a405e9e2@nixpkgs.nixlore.dev>
In-Reply-To: <278787@nixpkgs.nixlore.dev>
References: <278787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278787/commits/b545a405e9e228d8c8a6bce1379742d9586df8a1
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/teleport/11/default.nix | 5 +++++
 pkgs/servers/teleport/generic.nix    | 2 ++
 2 files changed, 7 insertions(+)

diff --git a/pkgs/servers/teleport/11/default.nix b/pkgs/servers/teleport/11/default.nix
index c461f65af572..564573dc58c4 100644
--- a/pkgs/servers/teleport/11/default.nix
+++ b/pkgs/servers/teleport/11/default.nix
@@ -14,4 +14,9 @@ callPackage ../generic.nix ({
     # https://github.com/NixOS/nixpkgs/issues/120738
     ../tsh.patch
   ];
+  knownVulnerabilities = [
+    "GHSA-hw4x-mcx5-9q36"
+    "GHSA-c9v7-wmwj-vf6x"
+    "GHSA-vfxf-76hv-v4w4"
+  ];
 } // builtins.removeAttrs args [ "callPackage" ])
diff --git a/pkgs/servers/teleport/generic.nix b/pkgs/servers/teleport/generic.nix
index f98e01de5152..dbae87243e48 100644
--- a/pkgs/servers/teleport/generic.nix
+++ b/pkgs/servers/teleport/generic.nix
@@ -26,6 +26,7 @@
 , cargoHash ? null
 , cargoLock ? null
 , yarnHash
+, knownVulnerabilities ? [ ]
 }:
 let
   # This repo has a private submodule "e" which fetchgit cannot handle without failing.
@@ -160,5 +161,6 @@ buildGoModule rec {
     # go-libfido2 is broken on platforms with less than 64-bit because it defines an array
     # which occupies more than 31 bits of address space.
     broken = stdenv.hostPlatform.parsed.cpu.bits < 64;
+    inherit knownVulnerabilities;
   };
 }
