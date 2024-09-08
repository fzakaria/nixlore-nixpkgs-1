From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] humann-db: init at 0-201901b
Date: Sun, 08 Sep 2024 15:38:17 +0000
Message-ID: <340539.patch.509f94195272@nixpkgs.nixlore.dev>
In-Reply-To: <340539@nixpkgs.nixlore.dev>
References: <340539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340539/commits/509f9419527228de31212727e2a1fbc3a28c6533
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/humann-db/package.nix | 50 +++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/hu/humann-db/package.nix

diff --git a/pkgs/by-name/hu/humann-db/package.nix b/pkgs/by-name/hu/humann-db/package.nix
new file mode 100644
index 000000000000..d73ed8a3a140
--- /dev/null
+++ b/pkgs/by-name/hu/humann-db/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  runCommand,
+  fetchzip,
+}:
+
+let
+  db_version = "201901b";
+in
+runCommand "humann-db"
+  (rec {
+    version = "0-${db_version}";
+
+    nucleotide = fetchzip {
+      name = "full_chocophlan.v296_${db_version}";
+      url = "http://huttenhower.sph.harvard.edu/humann_data/chocophlan/full_chocophlan.v296_${db_version}.tar.gz";
+      stripRoot = false;
+      hash = "sha256-+wMnQowBlQ3PNAHFNa1Z27cvHOGZrh1p6032IuWEanQ=";
+    };
+
+    protein = fetchzip {
+      name = "uniref90_annotated_v${db_version}_full";
+      url = "http://huttenhower.sph.harvard.edu/humann_data/uniprot/uniref_annotated/uniref90_annotated_v${db_version}_full.tar.gz";
+      stripRoot = false;
+      hash = "sha256-69ENV/Ff0NojKaaVr7n7OYuRzaGWAr+VCDpSKezY8XA=";
+    };
+
+    utilityMapping = fetchzip {
+      name = "full_mapping_v${db_version}";
+      url = "http://huttenhower.sph.harvard.edu/humann_data/full_mapping_v${db_version}.tar.gz";
+      stripRoot = false;
+      hash = "sha256-0IvLEe6CPGn0IVG//lJbuozD/K2LRxWnEAvCYxPtt7o=";
+    };
+
+    meta = {
+      description = "Database files for Humann";
+      homepage = "https://github.com/biobakery/humann";
+      license = lib.licenses.free; # These are raw data files not covered under copyright law
+      maintainers = with lib.maintainers; [ pandapip1 ];
+      platforms = lib.platforms.all;
+      hydraPlatforms = [ ]; # Exceeds Hydra's maximum build size
+    };
+  })
+  ''
+    mkdir -p $out
+
+    ln -s $nucleotide $out/nucleotide_database
+    ln -s $protein $out/protein_database
+    ln -s $utilityMapping $out/utility_mapping
+  ''
