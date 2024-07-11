From: "Andreas Voss" <andreas@anvo.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] azure-cli-extensions.application-insights: init at 1.2.1
Date: Thu, 11 Jul 2024 21:19:42 +0000
Message-ID: <326386.patch.38276988bd97@nixpkgs.nixlore.dev>
In-Reply-To: <326386@nixpkgs.nixlore.dev>
References: <326386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326386/commits/38276988bd97bf45cad0016dfa9affe8f9e5c47c
X-GitHub-Login: andreasuvoss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azure-cli/extensions-manual.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
index 6bd86c7a0a7e..da3bfbd0a8f1 100644
--- a/pkgs/by-name/az/azure-cli/extensions-manual.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-manual.nix
@@ -11,6 +11,18 @@
 }:
 
 {
+  application-insights = mkAzExtension rec {
+    pname = "application-insights";
+    version = "1.2.1";
+    url = "https://azcliprod.blob.core.windows.net/cli-extensions/application_insights-${version}-py2.py3-none-any.whl";
+    sha256 = "e1fa824eb587e2bec7f4cb4d1c4ce1033ab3d3fac65af42dd6218f673b019cee";
+    description = "Support for managing Application Insights components and querying metrics, events, and logs from such components";
+    propagatedBuildInputs = with python3Packages; [
+      isodate
+    ];
+    meta.maintainers = with lib.maintainers; [ andreasvoss ];
+  };
+
   azure-devops = mkAzExtension rec {
     pname = "azure-devops";
     version = "1.0.1";
