From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] csharp-ls: move to pkgs/by-name
Date: Fri, 16 Aug 2024 06:29:18 +0000
Message-ID: <335038.patch.ca97ea91ae31@nixpkgs.nixlore.dev>
In-Reply-To: <335038@nixpkgs.nixlore.dev>
References: <335038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335038/commits/ca97ea91ae3161fcd99b6a07004b0df50b90b06d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/csharp-ls/package.nix         | 27 +++++++++++++++++++
 .../language-servers/csharp-ls/default.nix    | 27 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 27 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/by-name/cs/csharp-ls/package.nix
 delete mode 100644 pkgs/development/tools/language-servers/csharp-ls/default.nix

diff --git a/pkgs/by-name/cs/csharp-ls/package.nix b/pkgs/by-name/cs/csharp-ls/package.nix
new file mode 100644
index 000000000000..5cae31845563
--- /dev/null
+++ b/pkgs/by-name/cs/csharp-ls/package.nix
@@ -0,0 +1,27 @@
+{ lib
+, buildDotnetGlobalTool
+, dotnetCorePackages
+}:
+let
+  inherit (dotnetCorePackages) sdk_8_0;
+in
+
+buildDotnetGlobalTool rec {
+  pname = "csharp-ls";
+  version = "0.14.0";
+
+  nugetHash = "sha256-agcx7VPIqGhl3NzdGLPwXYJsRuvSjL4SdbNg9vFjIh4=";
+
+  dotnet-sdk = sdk_8_0;
+  dotnet-runtime = sdk_8_0;
+
+  meta = with lib; {
+    description = "Roslyn-based LSP language server for C#";
+    mainProgram = "csharp-ls";
+    homepage = "https://github.com/razzmatazz/csharp-language-server";
+    changelog = "https://github.com/razzmatazz/csharp-language-server/releases/tag/v${version}";
+    license = licenses.mit;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/development/tools/language-servers/csharp-ls/default.nix b/pkgs/development/tools/language-servers/csharp-ls/default.nix
deleted file mode 100644
index 5cae31845563..000000000000
--- a/pkgs/development/tools/language-servers/csharp-ls/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ lib
-, buildDotnetGlobalTool
-, dotnetCorePackages
-}:
-let
-  inherit (dotnetCorePackages) sdk_8_0;
-in
-
-buildDotnetGlobalTool rec {
-  pname = "csharp-ls";
-  version = "0.14.0";
-
-  nugetHash = "sha256-agcx7VPIqGhl3NzdGLPwXYJsRuvSjL4SdbNg9vFjIh4=";
-
-  dotnet-sdk = sdk_8_0;
-  dotnet-runtime = sdk_8_0;
-
-  meta = with lib; {
-    description = "Roslyn-based LSP language server for C#";
-    mainProgram = "csharp-ls";
-    homepage = "https://github.com/razzmatazz/csharp-language-server";
-    changelog = "https://github.com/razzmatazz/csharp-language-server/releases/tag/v${version}";
-    license = licenses.mit;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ GaetanLepage ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4658573485ec..d43609da0e2b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -864,8 +864,6 @@ with pkgs;
 
   # Dotnet
 
-  csharp-ls = callPackage ../development/tools/language-servers/csharp-ls { };
-
   dotnetCorePackages = recurseIntoAttrs (callPackage ../development/compilers/dotnet {});
 
   dotnet-sdk_6 = dotnetCorePackages.sdk_6_0;
