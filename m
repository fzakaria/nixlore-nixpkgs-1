From: "criyle" <i+nixos@goj.ac>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-judge: 1.8.9 -> 1.9.0
Date: Sat, 01 Mar 2025 00:53:34 +0000
Message-ID: <385958.patch.a8f187da8178@nixpkgs.nixlore.dev>
In-Reply-To: <385958@nixpkgs.nixlore.dev>
References: <385958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385958/commits/a8f187da8178c9c7f0508e223a5faea2fa674c0b
X-GitHub-Login: criyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-judge/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/go/go-judge/package.nix b/pkgs/by-name/go/go-judge/package.nix
index 962423bd6ffb..3e1091a0ac84 100644
--- a/pkgs/by-name/go/go-judge/package.nix
+++ b/pkgs/by-name/go/go-judge/package.nix
@@ -5,18 +5,21 @@
 
 buildGoModule rec {
   pname = "go-judge";
-  version = "1.8.9";
+  version = "1.9.0";
 
   src = fetchFromGitHub {
     owner = "criyle";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-mYbE3QTnWrdfoqtI+RjXI+Vt7EjM7eHYBkTHfjURL6o=";
+    hash = "sha256-Dq3gs5iDpunI4NKuIJL3132jrJpyeuqnD/Z+WKTBLHg=";
   };
 
-  vendorHash = "sha256-47h/qN2vWTTrzoE7sEywYq8uGbyR04agbjiA+aEoQIQ=";
+  vendorHash = "sha256-phX5H1ImnBhcWWFnzoIsf/xgxw4HtTKFBvjtymKS7O0=";
 
-  tags = [ "nomsgpack" ];
+  tags = [
+    "nomsgpack"
+    "grpcnotrace"
+  ];
 
   subPackages = [ "cmd/go-judge" ];
 
@@ -28,7 +31,7 @@ buildGoModule rec {
 
   meta = with lib; {
     description = "High performance sandbox service based on container technologies";
-    homepage = "https://github.com/criyle/go-judge";
+    homepage = "https://docs.goj.ac";
     license = licenses.mit;
     mainProgram = "go-judge";
     maintainers = with maintainers; [ criyle ];
