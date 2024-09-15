From: "David Flanagan" <david@rawkode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] runme: 3.0.2 -> 3.7.1
Date: Sun, 15 Sep 2024 21:42:01 +0000
Message-ID: <342152.patch.99684d17aec7@nixpkgs.nixlore.dev>
In-Reply-To: <342152@nixpkgs.nixlore.dev>
References: <342152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342152/commits/99684d17aec7891ee77a696e043a25e5dc794262
X-GitHub-Login: rawkode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/runme/default.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/misc/runme/default.nix b/pkgs/development/tools/misc/runme/default.nix
index 8299ceba5395..07f24c3917a3 100644
--- a/pkgs/development/tools/misc/runme/default.nix
+++ b/pkgs/development/tools/misc/runme/default.nix
@@ -12,16 +12,16 @@
 
 buildGoModule rec {
   pname = "runme";
-  version = "3.0.2";
+  version = "3.7.1";
 
   src = fetchFromGitHub {
     owner = "stateful";
     repo = "runme";
     rev = "v${version}";
-    hash = "sha256-a+7Gff3Z1V17uaywoUE+nLVeVprB50Gslarcle/NPB8=";
+    hash = "sha256-b1HP5JCtQFA0+GIkMswb8o3k9zbD5sLrLR7yz8UivLk=";
   };
 
-  vendorHash = "sha256-QoZzEq1aC7cjY/RVp5Z5HhSuTFf2BSYQnfg0jSaeTJU=";
+  vendorHash = "sha256-qOM66jiSjAU5e6eGrM8kgJxWJzxwgHpLadx5pTjNFOs=";
 
   nativeBuildInputs = [
     installShellFiles
@@ -39,17 +39,21 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X=github.com/stateful/runme/internal/version.BuildDate=1970-01-01T00:00:00Z"
-    "-X=github.com/stateful/runme/internal/version.BuildVersion=${version}"
-    "-X=github.com/stateful/runme/internal/version.Commit=${src.rev}"
+    "-X=github.com/stateful/runme/v3/internal/version.BuildDate=1970-01-01T00:00:00Z"
+    "-X=github.com/stateful/runme/v3/internal/version.BuildVersion=${version}"
+    "-X=github.com/stateful/runme/v3/internal/version.Commit=${src.rev}"
   ];
 
+  # checkFlags = [
+  #   "-ldflags=-X=github.com/stateful/runme/v3/internal/version.BuildVersion=${version}"
+  # ];
+
   # tests fail to access /etc/bashrc on darwin
   doCheck = !stdenv.isDarwin;
 
   postPatch = ''
     substituteInPlace testdata/{categories/basic,runall/basic,script/basic}.txtar \
-      --replace /bin/bash "${runtimeShell}"
+      --replace-fail /bin/bash "${runtimeShell}"
   '';
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
