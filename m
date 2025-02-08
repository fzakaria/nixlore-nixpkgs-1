From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.materialx: do not auto-update
Date: Sat, 08 Feb 2025 20:33:46 +0000
Message-ID: <380449.patch.00c386ebc854@nixpkgs.nixlore.dev>
In-Reply-To: <380449@nixpkgs.nixlore.dev>
References: <380449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380449/commits/00c386ebc854ea4299b8aa6504a18552130a7652
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/development/python-modules/materialx/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/materialx/default.nix b/pkgs/development/python-modules/materialx/default.nix
index b3ad7bbe0804..5d2c09dfef7f 100644
--- a/pkgs/development/python-modules/materialx/default.nix
+++ b/pkgs/development/python-modules/materialx/default.nix
@@ -64,6 +64,12 @@ buildPythonPackage rec {
     ln -s $out/python $target_dir
   '';
 
+  # Update to 1.39 has major API changes and downstream software
+  # needs to adapt, first. So, do not include in mass updates. For reference, see
+  # https://github.com/NixOS/nixpkgs/pull/326466#issuecomment-2293029160
+  # and https://github.com/NixOS/nixpkgs/issues/380230
+  passthru.skipBulkUpdate = true;
+
   meta = {
     changelog = "https://github.com/AcademySoftwareFoundation/MaterialX/blob/${src.rev}/CHANGELOG.md";
     description = "Open standard for representing rich material and look-development content in computer graphics";
