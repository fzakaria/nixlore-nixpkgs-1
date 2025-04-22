From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] python312Packages.linien-client: mark broken like linien-common
Date: Tue, 22 Apr 2025 10:30:31 +0000
Message-ID: <400799.patch.04aad5ff659a@nixpkgs.nixlore.dev>
In-Reply-To: <400799@nixpkgs.nixlore.dev>
References: <400799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400799/commits/04aad5ff659aff92096212494ab53afa5a6b4042
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/linien-client/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/linien-client/default.nix b/pkgs/development/python-modules/linien-client/default.nix
index ae02d7119cbd..0772433ffa82 100644
--- a/pkgs/development/python-modules/linien-client/default.nix
+++ b/pkgs/development/python-modules/linien-client/default.nix
@@ -42,5 +42,7 @@ buildPythonPackage rec {
       fsagbuya
       doronbehar
     ];
+    # See comment near linien-common.meta.broken
+    broken = lib.versionAtLeast numpy.version "2";
   };
 }
