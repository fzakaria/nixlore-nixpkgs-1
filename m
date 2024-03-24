From: "Jonah Bron" <hi@jonah.id>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Added details and warnings to nukeReferences
Date: Sun, 24 Mar 2024 07:52:40 +0000
Message-ID: <298559.patch.e1bf2abd7e31@nixpkgs.nixlore.dev>
In-Reply-To: <298559@nixpkgs.nixlore.dev>
References: <298559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298559/commits/e1bf2abd7e31914b6d03e1b8516ae0dd0b52eacc
X-GitHub-Login: jonahbron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/nuke-references/default.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/build-support/nuke-references/default.nix b/pkgs/build-support/nuke-references/default.nix
index 4472d6eeddc1..6e0c1311b0b6 100644
--- a/pkgs/build-support/nuke-references/default.nix
+++ b/pkgs/build-support/nuke-references/default.nix
@@ -40,4 +40,17 @@ stdenvNoCC.mkDerivation {
   };
 
   meta.mainProgram = "nuke-refs";
+  meta.description = lib.mdDoc ''
+    The program `nuke-refs` created by this derivation replaces all
+    references to the Nix store in the specified files by a non-existant
+    path (/nix/store/eeee...).  This is useful for getting rid of
+    dependencies that you know are not actually needed at runtime.
+
+    Note that while this tool can be useful, it is not always the best
+    solution.  Frequently a better way to avoid references being in the
+    output is to symlink/copy all resources involved into the `/build`
+    directory during the patchPhase.  Also, this tool is strictly
+    _incompatible_ with any binary output that has a built-in checksum
+    mechanism, as it necessarily mutates the binary.
+  '';
 }
