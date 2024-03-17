From: "wrvsrx" <wrvsrx@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kde/plasma/systemsettings: add some dependencies
Date: Sun, 17 Mar 2024 11:40:50 +0000
Message-ID: <296619.patch.b3f95f1abfc8@nixpkgs.nixlore.dev>
In-Reply-To: <296619@nixpkgs.nixlore.dev>
References: <296619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296619/commits/b3f95f1abfc80e6ec7dff743802b354f093bb3e4
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently systemsettings can't be used to specify color themes outside
kde, it complains about that can't find `knewstuff` or `kquickcontrol`
modules. This commit fix that.
---
 pkgs/kde/plasma/systemsettings/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/kde/plasma/systemsettings/default.nix b/pkgs/kde/plasma/systemsettings/default.nix
index 2dd529b9380e..46e843ff5d45 100644
--- a/pkgs/kde/plasma/systemsettings/default.nix
+++ b/pkgs/kde/plasma/systemsettings/default.nix
@@ -1,4 +1,14 @@
-{mkKdeDerivation}:
+{
+  mkKdeDerivation,
+  knewstuff,
+  kdeclarative,
+  plasma-workspace,
+}:
 mkKdeDerivation {
   pname = "systemsettings";
+  extraBuildInputs = [
+    knewstuff
+    kdeclarative
+    plasma-workspace
+  ];
 }
