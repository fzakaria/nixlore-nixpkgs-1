From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] python313Packages.amshan: skip bulk update
Date: Sun, 09 Feb 2025 21:55:22 +0000
Message-ID: <380736.patch.24b53d053ecf@nixpkgs.nixlore.dev>
In-Reply-To: <380736@nixpkgs.nixlore.dev>
References: <380736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380736/commits/24b53d053ecf1bd358328aca8b6d15be1b772734
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/amshan/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/amshan/default.nix b/pkgs/development/python-modules/amshan/default.nix
index 82eaa056d876..f019474e89b4 100644
--- a/pkgs/development/python-modules/amshan/default.nix
+++ b/pkgs/development/python-modules/amshan/default.nix
@@ -37,6 +37,9 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "han" ];
 
+  # 2021.12.1 is an older version
+  passthru.skipBulkUpdate = true;
+
   meta = {
     description = "Decode smart power meter data stream of Cosem HDLC frames used by MBUS";
     longDescription = ''
