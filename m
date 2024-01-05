From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-23.11] teleport: 14.1.1 -> 14.3.0, teleport_13: 13.4.5 -> 13.4.14, teleport_12: 12.4.23 -> 12.4.32
Date: Fri, 05 Jan 2024 23:08:51 +0000
Message-ID: <278787.c1879364623@nixpkgs.nixlore.dev>
In-Reply-To: <278787@nixpkgs.nixlore.dev>
References: <278787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278787#issuecomment-1879364623
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @justinas What do you think about marking `teleport_11` with `knownVulnerabilities`? From my understanding it is EOL upstream and the bunch of security issues that have been fixed in the supported versions are also likely to affect `teleport_11`.

Yup, sounds good. v11 making it into 23.11 was an oversight.

This should do:
```diff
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

```
