From: "James Conroy-Finn" <git@invetica.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] cljfmt: Remove references to GraalVM derivation
Date: Thu, 23 Nov 2023 19:11:24 +0000
Message-ID: <269479.patch.df99d99aed04@nixpkgs.nixlore.dev>
In-Reply-To: <269479@nixpkgs.nixlore.dev>
References: <269479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269479/commits/df99d99aed04bbd8d65eb2ea49d72353a4d221d5
X-GitHub-Login: jcf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cljfmt/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/cl/cljfmt/package.nix b/pkgs/by-name/cl/cljfmt/package.nix
index 1c6f30cc9d76..9be40d69f708 100644
--- a/pkgs/by-name/cl/cljfmt/package.nix
+++ b/pkgs/by-name/cl/cljfmt/package.nix
@@ -1,5 +1,7 @@
 { lib
 , buildGraalvmNativeImage
+, graalvmCEPackages
+, removeReferencesTo
 , fetchurl
 , nix-update-script
 , testers
@@ -15,6 +17,10 @@ buildGraalvmNativeImage rec {
     sha256 = "sha256-vEldQ7qV375mHMn3OUdn0FaPd+f/v9g+C+PuzbSTWtk=";
   };
 
+  graalvmDrv = graalvmCEPackages.graalvm-ce;
+
+  nativeBuildInputs = [ removeReferencesTo ];
+
   extraNativeImageBuildArgs = [
     "-H:+ReportExceptionStackTraces"
     "-H:Log=registerResource:"
@@ -24,6 +30,10 @@ buildGraalvmNativeImage rec {
     "--no-fallback"
   ];
 
+  postInstall = ''
+    remove-references-to -t ${graalvmDrv} $out/bin/${pname}
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   passthru.tests.version = testers.testVersion {
