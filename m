From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/licenses: add bsd3Lbnl
Date: Tue, 12 Nov 2024 14:21:44 +0000
Message-ID: <355442.patch.8487e692fd7a@nixpkgs.nixlore.dev>
In-Reply-To: <355442@nixpkgs.nixlore.dev>
References: <355442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355442/commits/8487e692fd7afba356fe8d5a55a4b60d98612906
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix                                           | 5 +++++
 .../plugins/ventura-psychrometric-panel/default.nix        | 7 +------
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 9affe6a2d63c..eb0de0509ac3 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -213,6 +213,11 @@ lib.mapAttrs mkLicense ({
     fullName = "BSD 3-Clause Clear License";
   };
 
+  bsd3Lbnl = {
+    spdxId = "BSD-3-Clause-LBNL";
+    fullName = "Lawrence Berkeley National Labs BSD variant license";
+  };
+
   bsdOriginal = {
     spdxId = "BSD-4-Clause";
     fullName = ''BSD 4-clause "Original" or "Old" License'';
diff --git a/pkgs/servers/monitoring/grafana/plugins/ventura-psychrometric-panel/default.nix b/pkgs/servers/monitoring/grafana/plugins/ventura-psychrometric-panel/default.nix
index 0b500e632039..28cdd3f09446 100644
--- a/pkgs/servers/monitoring/grafana/plugins/ventura-psychrometric-panel/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/ventura-psychrometric-panel/default.nix
@@ -6,12 +6,7 @@ grafanaPlugin rec {
   zipHash = "sha256-Y/Eh3eWZkPS8Q1eha7sEJ3wTMI7QxOr7MEbPc25fnGg=";
   meta = with lib; {
     description = "Grafana plugin to display air conditions on a psychrometric chart.";
-    license = licenses.bsd3 // {
-      spdxId = "BSD-3-Clause-LBNL";
-      url = "https://spdx.org/licenses/BSD-3-Clause-LBNL.html";
-      fullName = "Lawrence Berkeley National Labs BSD variant license";
-      shortName = "lbnl-bsd3";
-    };
+    license = licenses.bsd3Lbnl;
     maintainers = with maintainers; [ nagisa ];
     platforms = platforms.unix;
   };
