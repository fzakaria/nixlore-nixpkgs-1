From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] electron-source: try to avoid log spam
Date: Thu, 27 Mar 2025 13:29:29 +0000
Message-ID: <393727.patch.8a1dcb8b00f1@nixpkgs.nixlore.dev>
In-Reply-To: <393727@nixpkgs.nixlore.dev>
References: <393727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393727/commits/8a1dcb8b00f13af09ce07eb293b8aa693a0be9d9
X-GitHub-Login: jmmaloney4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a precaution and to avoid problems with hydra builds that had to
be fixed in the past. References: ce04dc5 (#378988) and 3f514d3.

(cherry picked from commit 506d38b43275ad601c917c1c542fd7d2aad3dffc)
---
 pkgs/development/tools/electron/common.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
index f8fb593f6915..54579fb6ba85 100644
--- a/pkgs/development/tools/electron/common.nix
+++ b/pkgs/development/tools/electron/common.nix
@@ -67,6 +67,16 @@ in
 
   env =
     base.env
+    // {
+      # Hydra can fail to build electron due to clang spamming deprecation
+      # warnings mid-build, causing the build log to grow beyond the limit
+      # of 64mb and then getting killed by Hydra.
+      # For some reason, the log size limit appears to only be enforced on
+      # aarch64-linux. x86_64-linux happily succeeds to build with ~180mb. To
+      # unbreak the build on h.n.o, we simply disable those warnings for now.
+      # https://hydra.nixos.org/build/283952243
+      NIX_CFLAGS_COMPILE = base.env.NIX_CFLAGS_COMPILE + " -Wno-deprecated";
+    }
     // lib.optionalAttrs (lib.versionAtLeast info.version "35") {
       # Needed for header generation in electron 35 and above
       ELECTRON_OUT_DIR = "Release";
