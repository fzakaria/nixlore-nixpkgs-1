From: "James Taranto" <taranto.james@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains-resharper: init at 2023.3.3
Date: Sun, 10 Mar 2024 03:36:53 +0000
Message-ID: <294639.patch.d7d7d5e58444@nixpkgs.nixlore.dev>
In-Reply-To: <294639@nixpkgs.nixlore.dev>
References: <294639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294639/commits/d7d7d5e5844436a6699a1a262ad701fe1aaeac8d
X-GitHub-Login: tarantoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../je/jetbrains-resharper/package.nix        | 64 +++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/je/jetbrains-resharper/package.nix

diff --git a/pkgs/by-name/je/jetbrains-resharper/package.nix b/pkgs/by-name/je/jetbrains-resharper/package.nix
new file mode 100644
index 000000000000..0fe86e957389
--- /dev/null
+++ b/pkgs/by-name/je/jetbrains-resharper/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  pkgs,
+  buildDotnetModule,
+  emptyDirectory,
+  stdenv,
+  mkNugetDeps,
+}: let
+  nugetName = "JetBrains.ReSharper.GlobalTools";
+  version = "2023.3.3";
+  nugetSha256 = "sha256-Nn3imJvnqLe02gR1GyUHYH4+XkrNnhLy9dyCjJCkB7M=";
+  pname = "jb";
+in
+  buildDotnetModule {
+    inherit nugetName version nugetSha256 pname;
+
+    src = emptyDirectory;
+
+    executables = "jb";
+
+    dotnet-runtime = pkgs.dotnet-sdk;
+
+    nugetDeps = mkNugetDeps {
+      name = pname;
+      nugetDeps = {fetchNuGet}: [
+        (fetchNuGet {
+          pname = nugetName;
+          inherit version;
+          sha256 = nugetSha256;
+        })
+      ];
+    };
+
+    projectFile = "";
+
+    useDotnetFromEnv = true;
+
+    dontBuild = true;
+
+    installPhase = ''
+      runHook preInstall
+
+      dotnet tool install --tool-path $out/lib/${pname} ${nugetName} ${
+        if stdenv.isAarch64
+        then "--arch arm64"
+        else ""
+      }
+
+      # remove files that contain nix store paths to temp nuget sources we made
+      find $out -name 'project.assets.json' -delete
+      find $out -name '.nupkg.metadata' -delete
+
+      runHook postInstall
+    '';
+
+    meta = with lib; {
+      homepage = "https://www.jetbrains.com/help/resharper/ReSharper_Command_Line_Tools.html";
+      changelog = "https://www.jetbrains.com/resharper/whatsnew/";
+      license = licenses.unfree;
+      platforms = platforms.unix;
+      maintainers = with maintainers; [tarantoj];
+      mainProgram = "jb";
+    };
+  }
