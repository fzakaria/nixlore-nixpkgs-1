From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] bicep: relax dotnet SDK rollForward
Date: Fri, 28 Feb 2025 01:55:53 +0000
Message-ID: <385695.patch.5b6a8be04a00@nixpkgs.nixlore.dev>
In-Reply-To: <385695@nixpkgs.nixlore.dev>
References: <385695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385695/commits/5b6a8be04a0063b30561558f2c4356cefb929180
X-GitHub-Login: c4lliope
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0e971ddda5062488ea32c96711b1bd1dcfda17fe)
---
 pkgs/by-name/bi/bicep/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/bi/bicep/package.nix b/pkgs/by-name/bi/bicep/package.nix
index 129b0b53144d..728079363532 100644
--- a/pkgs/by-name/bi/bicep/package.nix
+++ b/pkgs/by-name/bi/bicep/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   dotnetCorePackages,
   mono,
+  jq,
 }:
 
 buildDotnetModule rec {
@@ -20,6 +21,9 @@ buildDotnetModule rec {
 
   postPatch = ''
     substituteInPlace src/Directory.Build.props --replace-fail "<TreatWarningsAsErrors>true</TreatWarningsAsErrors>" ""
+    # Upstream uses rollForward = disable, which pins to an *exact* .NET SDK version.
+    jq '.sdk.rollForward = "latestMinor"' < global.json > global.json.tmp
+    mv global.json.tmp global.json
   '';
 
   projectFile = "src/Bicep.Cli/Bicep.Cli.csproj";
@@ -30,6 +34,8 @@ buildDotnetModule rec {
 
   dotnet-runtime = dotnetCorePackages.runtime_8_0;
 
+  nativeBuildInputs = [ jq ];
+
   doCheck = !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64); # mono is not available on aarch64-darwin
 
   nativeCheckInputs = [ mono ];
