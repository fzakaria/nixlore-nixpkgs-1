From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] python313Packages.microsoft-kiota-abstractions: skip bulk update
Date: Mon, 27 Jan 2025 09:03:55 +0000
Message-ID: <377253.patch.583b4e778228@nixpkgs.nixlore.dev>
In-Reply-To: <377253@nixpkgs.nixlore.dev>
References: <377253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377253/commits/583b4e7782280aa564c445c6c2e3be76d378c39f
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/microsoft-kiota-abstractions/default.nix    | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/microsoft-kiota-abstractions/default.nix b/pkgs/development/python-modules/microsoft-kiota-abstractions/default.nix
index b08c4ce1b629..21615bac8be2 100644
--- a/pkgs/development/python-modules/microsoft-kiota-abstractions/default.nix
+++ b/pkgs/development/python-modules/microsoft-kiota-abstractions/default.nix
@@ -42,6 +42,9 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "kiota_abstractions" ];
 
+  # detects the wrong tag on the repo
+  passthru.skipBulkUpdate = true;
+
   meta = with lib; {
     description = "Abstractions library for Kiota generated Python clients";
     homepage = "https://github.com/microsoft/kiota-abstractions-python";
