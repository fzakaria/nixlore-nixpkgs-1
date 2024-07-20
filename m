From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.ax: relax botorch version requirement
Date: Sat, 20 Jul 2024 19:53:31 +0000
Message-ID: <328732.patch.b2df3187bcfc@nixpkgs.nixlore.dev>
In-Reply-To: <328732@nixpkgs.nixlore.dev>
References: <328732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328732/commits/b2df3187bcfc42f8ab398b3edd84bd3cd881096a
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ax/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/ax/default.nix b/pkgs/development/python-modules/ax/default.nix
index dddcc6e1ebeb..7b3cc8f2b1c2 100644
--- a/pkgs/development/python-modules/ax/default.nix
+++ b/pkgs/development/python-modules/ax/default.nix
@@ -49,6 +49,8 @@ buildPythonPackage rec {
     pyre-extensions
   ];
 
+  env.ALLOW_BOTORCH_LATEST = "1";
+
   checkInputs = [
     hypothesis
     mercurial
