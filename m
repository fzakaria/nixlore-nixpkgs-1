From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.fcl: fixed build
Date: Wed, 26 Feb 2025 14:29:04 +0000
Message-ID: <385270.patch.d4b6d9dba5eb@nixpkgs.nixlore.dev>
In-Reply-To: <385270@nixpkgs.nixlore.dev>
References: <385270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385270/commits/d4b6d9dba5eba091f4f0fd8f22138116f1430c68
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 33d62cd4de67..4da9bf075840 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -372,7 +372,7 @@ let
     EMCluster = [ pkgs.lapack ];
     fangs = [ pkgs.cargo ];
     fastpng = [ pkgs.zlib.dev ];
-    fcl = [ pkgs.cargo ];
+    fcl = with pkgs; [ cargo rustc ];
     fftw = [ pkgs.fftw.dev ];
     fftwtools = with pkgs; [ fftw.dev pkg-config ];
     fingerPro = [ pkgs.gsl ];
