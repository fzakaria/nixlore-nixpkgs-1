From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] opentabletdriver: 0.6.4.0-unstable-2024-11-25 -> 0.6.5.0
Date: Fri, 20 Dec 2024 12:24:02 +0000
Message-ID: <366791.patch.34e0981ede3e@nixpkgs.nixlore.dev>
In-Reply-To: <366791@nixpkgs.nixlore.dev>
References: <366791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366791/commits/34e0981ede3ea626ca5c8ed7159d8186938c2426
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentabletdriver/deps.json   | 5 +++++
 pkgs/by-name/op/opentabletdriver/package.nix | 9 +++------
 2 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/op/opentabletdriver/deps.json b/pkgs/by-name/op/opentabletdriver/deps.json
index 89827461a22f..3a9322d5d7fb 100644
--- a/pkgs/by-name/op/opentabletdriver/deps.json
+++ b/pkgs/by-name/op/opentabletdriver/deps.json
@@ -19,6 +19,11 @@
     "version": "3.0.2",
     "hash": "sha256-b8LCEIZCLJdYcJXQqI3TGDmkLrmLhz84eoTq+qP5xvU="
   },
+  {
+    "pname": "DiffPlex",
+    "version": "1.7.2",
+    "hash": "sha256-Vsn81duAmPIPkR40h5bEz7hgtF5Kt5nAAGhQZrQbqxE="
+  },
   {
     "pname": "Eto.Forms",
     "version": "2.5.10",
diff --git a/pkgs/by-name/op/opentabletdriver/package.nix b/pkgs/by-name/op/opentabletdriver/package.nix
index 08b5641265d2..34fe197a39f8 100644
--- a/pkgs/by-name/op/opentabletdriver/package.nix
+++ b/pkgs/by-name/op/opentabletdriver/package.nix
@@ -20,19 +20,16 @@
 
 buildDotnetModule rec {
   pname = "OpenTabletDriver";
-  version = "0.6.4.0-unstable-2024-11-25";
+  version = "0.6.5.0";
 
   src = fetchFromGitHub {
     owner = "OpenTabletDriver";
     repo = "OpenTabletDriver";
-    rev = "8b88b8bdc5144391f10eb61ee77803ba0ee83718"; # 0.6.x branch
-    hash = "sha256-5JKkSqV9owkHgWXfjiyv5QRh86apDCPzpA6qha1i4D4=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-ILnwHfcV/tW59TLDpAeDwJK708IQfMFBOYuqRtED0kw=";
   };
 
-  dotnetInstallFlags = [ "--framework=net8.0" ];
-
   dotnet-sdk = dotnetCorePackages.sdk_8_0;
-  dotnet-runtime = dotnetCorePackages.runtime_8_0;
 
   projectFile = [
     "OpenTabletDriver.Console"
