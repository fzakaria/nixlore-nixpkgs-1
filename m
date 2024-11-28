From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pywal16: add updateScript
Date: Thu, 28 Nov 2024 06:18:51 +0000
Message-ID: <359741.patch.f313eefa97ba@nixpkgs.nixlore.dev>
In-Reply-To: <359741@nixpkgs.nixlore.dev>
References: <359741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359741/commits/f313eefa97ba49cf02c4fe4b9e2cdb1330d88568
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pywal16/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/py/pywal16/package.nix b/pkgs/by-name/py/pywal16/package.nix
index 466475af7006..ec8c8e100e77 100644
--- a/pkgs/by-name/py/pywal16/package.nix
+++ b/pkgs/by-name/py/pywal16/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   imagemagick,
   installShellFiles,
+  nix-update-script,
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -50,6 +51,8 @@ python3.pkgs.buildPythonApplication rec {
     ];
   };
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "16 colors fork of pywal";
     homepage = "https://github.com/eylles/pywal16";
