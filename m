From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.terminal-emulators: Disable lomiri-terminal-app colour test
Date: Fri, 13 Sep 2024 12:10:19 +0000
Message-ID: <341573.patch.d2cf5dda65bb@nixpkgs.nixlore.dev>
In-Reply-To: <341573@nixpkgs.nixlore.dev>
References: <341573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341573/commits/d2cf5dda65bbf2cdacbcf652fee527e5987d39d9
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

02a4d9a728489f78a8265d84c6fd6c1057f449d1 made the colour output of the terminal(?) in the icewm environment
on x86_64 BGR instead of RGB, but not on aarch64. Just disable for now.
---
 nixos/tests/terminal-emulators.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/terminal-emulators.nix b/nixos/tests/terminal-emulators.nix
index 3cf99fe7fc2f..c72b1c390e8c 100644
--- a/nixos/tests/terminal-emulators.nix
+++ b/nixos/tests/terminal-emulators.nix
@@ -62,6 +62,9 @@ let tests = {
       konsole.pkg = p: p.plasma5Packages.konsole;
 
       lomiri-terminal-app.pkg = p: p.lomiri.lomiri-terminal-app;
+      # after recent Mesa change, borked software rendering config under x86_64 icewm?
+      # BGR colour display on x86_64, RGB on aarch64
+      lomiri-terminal-app.colourTest = false;
 
       lxterminal.pkg = p: p.lxterminal;
 
