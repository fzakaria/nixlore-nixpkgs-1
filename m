From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python312Packages.connexion: skip failing test
Date: Mon, 11 Nov 2024 23:34:25 +0000
Message-ID: <355304.patch.e794f788b769@nixpkgs.nixlore.dev>
In-Reply-To: <355304@nixpkgs.nixlore.dev>
References: <355304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355304/commits/e794f788b769e959265cfe0b1cca422abf064d2c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/connexion/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/connexion/default.nix b/pkgs/development/python-modules/connexion/default.nix
index bd19ae31caa2..0b2368395cf3 100644
--- a/pkgs/development/python-modules/connexion/default.nix
+++ b/pkgs/development/python-modules/connexion/default.nix
@@ -91,6 +91,8 @@ buildPythonPackage rec {
     "test_get_bad_default_response"
     "test_schema_response"
     "test_writeonly"
+    # test expects "{'name': 'foo', 'type': 'string'}" rather than "{'type': 'string', 'name': 'foo'}"
+    "test_invalid_type"
   ];
 
   meta = with lib; {
