From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/68] python312Packages.pyoverkiz: fix tests with aiohttp 3.10
Date: Wed, 07 Aug 2024 21:26:11 +0000
Message-ID: <333095.patch.687ed7e5f692@nixpkgs.nixlore.dev>
In-Reply-To: <333095@nixpkgs.nixlore.dev>
References: <333095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333095/commits/687ed7e5f6922e969e4dcdae1a085c8c52dde6a1
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyoverkiz/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/pyoverkiz/default.nix b/pkgs/development/python-modules/pyoverkiz/default.nix
index bca06fd41de6..0cc34cdc4b0b 100644
--- a/pkgs/development/python-modules/pyoverkiz/default.nix
+++ b/pkgs/development/python-modules/pyoverkiz/default.nix
@@ -37,6 +37,12 @@ buildPythonPackage rec {
       excludes = [ "poetry.lock" ];
       hash = "sha256-KzagDvljkKoUJT+41o7Jv5OPLpPXQDeGmz3O/HOk1YQ=";
     })
+    # https://github.com/iMicknl/python-overkiz-api/pull/1326
+    (fetchpatch2 {
+      name = "aiohttp-3.10-compat.patch";
+      url = "https://github.com/iMicknl/python-overkiz-api/commit/f745c0a9cd654579135624aa472723f85d301aed.patch";
+      hash = "sha256-FXyWLnbu0Kqe/dWrWdi4cvyttDQqexhHo0nTumfUo4g=";
+    })
   ];
 
   build-system = [ poetry-core ];
