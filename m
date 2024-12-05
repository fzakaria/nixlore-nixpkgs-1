From: =?utf-8?q?Gabriel_N=C3=BCtzi?= <gabriel.nuetzi@sdsc.ethz.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gocover-cobertura: 1.2.0 -> 1.3.0
Date: Thu, 05 Dec 2024 22:26:04 +0000
Message-ID: <362221.patch.940ff8f2c73f@nixpkgs.nixlore.dev>
In-Reply-To: <362221@nixpkgs.nixlore.dev>
References: <362221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362221/commits/940ff8f2c73f4eb6958d316e419aa9afacc5e4cf
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gocover-cobertura/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/gocover-cobertura/package.nix b/pkgs/by-name/go/gocover-cobertura/package.nix
index bc8b4e9f0f2b..c2700e36f1ff 100644
--- a/pkgs/by-name/go/gocover-cobertura/package.nix
+++ b/pkgs/by-name/go/gocover-cobertura/package.nix
@@ -5,16 +5,17 @@
 
 buildGoModule rec {
   pname = "gocover-cobertura";
-  version = "1.2.0";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "boumenot";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-nbwqfObU1tod5gWa9UbhmS6CpLLilvFyvNJ6XjeR8Qc=";
+    sha256 = "sha256-Cxv1iuCYHSI0BFR1OLbeDIQfVLlMDxlTgU7ljpXWHjU=";
   };
 
-  vendorHash = null;
+  deleteVendor = true;
+  vendorHash = "sha256-b1fUikmBnc+q0KsRhK9p4VJjVnt6XFjmX9AE48TAxXg=";
 
   ldflags = [ "-s" "-w" ];
 
@@ -23,6 +24,6 @@ buildGoModule rec {
     description = "This is a simple helper tool for generating XML output in Cobertura format for CIs like Jenkins and others from go tool cover output";
     mainProgram = "gocover-cobertura";
     license = licenses.mit;
-    maintainers = with maintainers; [ hmajid2301 ];
+    maintainers = with maintainers; [ gabyx hmajid2301 ];
   };
 }
