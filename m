From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] bicep: relax dotnet SDK rollForward
Date: Wed, 12 Feb 2025 15:25:11 +0000
Message-ID: <381484.patch.0e971ddda506@nixpkgs.nixlore.dev>
In-Reply-To: <381484@nixpkgs.nixlore.dev>
References: <381484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381484/commits/0e971ddda5062488ea32c96711b1bd1dcfda17fe
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bicep/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/bi/bicep/package.nix b/pkgs/by-name/bi/bicep/package.nix
index 2f72cd05cdcf..6a35c139b3c4 100644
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
 
   projectFile = [
@@ -33,6 +37,8 @@ buildDotnetModule rec {
 
   dotnet-runtime = dotnetCorePackages.runtime_8_0;
 
+  nativeBuildInputs = [ jq ];
+
   doCheck = !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64); # mono is not available on aarch64-darwin
 
   nativeCheckInputs = [ mono ];
