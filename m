From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] haskellPackages.brillo*: allow bytestring >= 0.12
Date: Thu, 24 Apr 2025 19:01:19 +0000
Message-ID: <401526.patch.34438325fe5a@nixpkgs.nixlore.dev>
In-Reply-To: <401526@nixpkgs.nixlore.dev>
References: <401526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401526/commits/34438325fe5aa275f6393c2c9fc1857f80aa4050
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The next version(s) of brillo* won't need these overrides as the
dependency on bytestring has been removed in the upstream repository.
---
 pkgs/development/haskell-modules/configuration-common.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index b16d1bd26562..20108c46d032 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3094,6 +3094,14 @@ self: super:
     assert super.hw-bits.version == "0.7.2.2";
     doJailbreak super.hw-bits;
 
+  # 2025-04-23: jailbreak to allow bytestring >= 0.12
+  brillo-rendering = lib.warnIf (
+    super.brillo-rendering.version != "1.13.3"
+  ) "haskellPackages.brillo-rendering override can be dropped" doJailbreak super.brillo-rendering;
+  brillo = lib.warnIf (
+    super.brillo.version != "1.13.3"
+  ) "haskellPackages.brillo override can be dropped" doJailbreak super.brillo;
+
   # 2025-04-13: jailbreak to allow th-abstraction >= 0.7
   crucible =
     assert super.crucible.version == "0.7.2";
