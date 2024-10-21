From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] crosvm.updateScript: update cargoHash
Date: Mon, 21 Oct 2024 19:33:05 +0000
Message-ID: <350319.patch.5e5421c08c74@nixpkgs.nixlore.dev>
In-Reply-To: <350319@nixpkgs.nixlore.dev>
References: <350319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350319/commits/5e5421c08c74bfd6da252db12da206f8d1e1a259
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/crosvm/update.py | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/crosvm/update.py b/pkgs/applications/virtualization/crosvm/update.py
index 62e195d3426f..92444d287478 100755
--- a/pkgs/applications/virtualization/crosvm/update.py
+++ b/pkgs/applications/virtualization/crosvm/update.py
@@ -1,5 +1,5 @@
 #! /usr/bin/env nix-shell
-#! nix-shell -p common-updater-scripts python3
+#! nix-shell -p common-updater-scripts nix-update python3
 #! nix-shell -i python
 
 import csv
@@ -52,3 +52,6 @@ with urlopen(f'https://chromium.googlesource.com/chromiumos/platform/crosvm/+log
 
 # Update the version, git revision, and hash in crosvm's default.nix.
 subprocess.run(['update-source-version', 'crosvm', f'--rev={rev}', version])
+
+# Update cargoHash.
+subprocess.run(['nix-update', '--version=skip', 'crosvm'])
