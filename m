From: "Cyril Cohen" <cohen@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coqPackages_8_19.coqhammer: init
Date: Tue, 18 Jun 2024 05:48:00 +0000
Message-ID: <320697.patch.fd27a55e20ba@nixpkgs.nixlore.dev>
In-Reply-To: <320697@nixpkgs.nixlore.dev>
References: <320697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320697/commits/fd27a55e20ba563e6b051f65dcbc2ad3177f96fb
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../coq-modules/coqhammer/default.nix         | 20 +++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/development/coq-modules/coqhammer/default.nix b/pkgs/development/coq-modules/coqhammer/default.nix
index edf573bcccf5..c820b2696c7f 100644
--- a/pkgs/development/coq-modules/coqhammer/default.nix
+++ b/pkgs/development/coq-modules/coqhammer/default.nix
@@ -5,6 +5,10 @@ mkCoqDerivation {
   pname = "coqhammer";
   owner = "lukaszcz";
   defaultVersion = with lib.versions; lib.switch coq.coq-version [
+    { case = "8.19"; out = "1.3.2-coq8.19"; }
+    { case = "8.18"; out = "1.3.2-coq8.18"; }
+    { case = "8.17"; out = "1.3.2-coq8.17"; }
+    { case = "8.16"; out = "1.3.2-coq8.16"; }
     { case = "8.15"; out = "1.3.2-coq8.15"; }
     { case = "8.14"; out = "1.3.2-coq8.14"; }
     { case = "8.13"; out = "1.3.2-coq8.13"; }
@@ -14,6 +18,22 @@ mkCoqDerivation {
     { case = "8.9";  out = "1.1.1-coq8.9"; }
     { case = "8.8";  out = "1.1-coq8.8"; }
   ] null;
+  release."1.3.2-coq8.19" = {
+    sha256 = "sha256-Zd7piAWlKPAZKEz7HVWxhnzOLbA/eR9C/E0T298MJVY=";
+    version = "1.3.2";
+    rev = "v1.3.2+8.19";};
+  release."1.3.2-coq8.18" = {
+    sha256 = "sha256-D+tQ+1YrSbbqc54U5UlxW1Hhly49TB2pu1LEPL2Eo64=";
+    version = "1.3.2";
+    rev  = "v1.3.2+8.18";};
+  release."1.3.2-coq8.17" = {
+    sha256 = "sha256-2fw66z3yFKs5g+zNCeYXiEyxPzjUr+lGDciiQiuuMAs=";
+    version = "1.3.2";
+    rev  = "v1.3.2+8.17";};
+  release."1.3.2-coq8.16" = {
+    sha256 = "sha256-+j2Mg9n4heXbhjRaqiTQfgBxRqfw6TPYbIuCdhu8OeE=";
+    version = "1.3.2";
+    rev  = "v1.3.2+8.16";};
   release."1.3.2-coq8.15".sha256 = "sha256:0n0y9wda8bx88r17ls9541ibxw013ghp73zshgb65bi7ibznbhha";
   release."1.3.2-coq8.15".rev = "9a3e689036f12c09800ca3bac05054af0cc49233";
   release."1.3.2-coq8.14".sha256 = "sha256:1pvs4p95lr31jb86f33p2q9v8zq3xbci1fk6s6a2g2snfxng1574";
