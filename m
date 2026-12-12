From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] omnisharp-roslyn: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:59:14 +0000
Message-ID: <601294.patch.475f75c430c8@nixpkgs.nixlore.dev>
In-Reply-To: <601294@nixpkgs.nixlore.dev>
References: <601294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601294/commits/475f75c430c801b88d5b27678dcae088d07ad2fe
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/omnisharp-roslyn/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/om/omnisharp-roslyn/package.nix b/pkgs/by-name/om/omnisharp-roslyn/package.nix
index c5b8e875acf5..7495536694b7 100644
--- a/pkgs/by-name/om/omnisharp-roslyn/package.nix
+++ b/pkgs/by-name/om/omnisharp-roslyn/package.nix
@@ -24,13 +24,19 @@ let
 
     projectFile = "src/OmniSharp.Stdio.Driver/OmniSharp.Stdio.Driver.csproj";
     nugetDeps = ./deps.json;
+    strictDeps = true;
+    __structuredAttrs = true;
 
     dotnet-sdk = sdk_10_0;
     dotnet-runtime = sdk_10_0;
 
-    dotnetInstallFlags = [ "--framework net10.0" ];
+    dotnetInstallFlags = [
+      "--framework"
+      "net10.0"
+    ];
     dotnetBuildFlags = [
-      "--framework net10.0"
+      "--framework"
+      "net10.0"
       "--no-self-contained"
     ];
     dotnetFlags = [
