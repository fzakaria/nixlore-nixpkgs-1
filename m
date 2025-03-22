From: "Chan Siu Man" <siuman.chan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ibus-table-chinese: Fix missing share/ibus-table
Date: Sat, 22 Mar 2025 20:35:44 +0000
Message-ID: <392193.patch.ba53a0b79eb9@nixpkgs.nixlore.dev>
In-Reply-To: <392193@nixpkgs.nixlore.dev>
References: <392193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392193/commits/ba53a0b79eb90c5a03778f5624f64dd3b165a830
X-GitHub-Login: Chan-Siu-Man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix https://github.com/NixOS/nixpkgs/issues/392191.
---
 .../inputmethods/ibus-engines/ibus-table-chinese/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-table-chinese/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-table-chinese/default.nix
index 23341215e279..b3fa027bec8a 100644
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-table-chinese/default.nix
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-table-chinese/default.nix
@@ -66,6 +66,11 @@ stdenv.mkDerivation {
     export HOME=$(mktemp -d)/ibus-table-chinese
   '';
 
+  # Fix missing share/ibus-table, see https://github.com/NixOS/nixpkgs/issues/392191
+  postInstall = ''
+    cp -r /build/source/share/ibus-table $out/share
+  '';
+
   postFixup = ''
     rm -rf $HOME
   '';
