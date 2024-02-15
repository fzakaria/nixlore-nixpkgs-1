From: "aiotter" <git@aiotter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] git-filter-repo: add passthru.updateScript
Date: Thu, 15 Feb 2024 09:39:11 +0000
Message-ID: <288999.patch.c6ad9424001b@nixpkgs.nixlore.dev>
In-Reply-To: <288999@nixpkgs.nixlore.dev>
References: <288999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288999/commits/c6ad9424001b5c6531bf2c879a754499330808ba
X-GitHub-Login: aiotter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/git-filter-repo/default.nix    | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/development/python-modules/git-filter-repo/default.nix b/pkgs/development/python-modules/git-filter-repo/default.nix
index 3b3bb1d2e258..d56ec5603566 100644
--- a/pkgs/development/python-modules/git-filter-repo/default.nix
+++ b/pkgs/development/python-modules/git-filter-repo/default.nix
@@ -6,6 +6,7 @@
 , installShellFiles
 , pythonOlder
 , setuptools-scm
+, writeScript
 }:
 
 buildPythonPackage rec {
@@ -60,4 +61,18 @@ buildPythonPackage rec {
     license = with licenses; [ mit /* or */ gpl2Plus ];
     maintainers = with maintainers; [ fab ];
   };
+
+  passthru.updateScript = writeScript "update-${pname}" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p common-updater-scripts curl jq nix-update
+
+    set -eu -o pipefail
+
+    # Update program
+    nix-update ${pname}
+
+    # Update docs
+    docs_latest=$(curl -s https://api.github.com/repos/newren/git-filter-repo/commits/heads/docs/status | jq -r '.sha')
+    [[ "${docs_version}" = "$docs_latest" ]] || update-source-version ${pname} "$docs_latest" --version-key=docs_version --source-key=docs
+  '';
 }
