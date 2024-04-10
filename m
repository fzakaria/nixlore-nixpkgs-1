From: "Corinna Raab" <cor.rizzle@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python312Packages.clifford: mark as broken
Date: Wed, 10 Apr 2024 22:19:16 +0000
Message-ID: <303231.patch.4ec09aff58ed@nixpkgs.nixlore.dev>
In-Reply-To: <303231@nixpkgs.nixlore.dev>
References: <303231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303231/commits/4ec09aff58edc116a66ba94909a2423b2425b6dc
X-GitHub-Login: cor-rizzle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't work with latest numba
https://github.com/pygae/clifford/issues/430
https://github.com/numba/numba/pull/9353
---
 pkgs/development/python-modules/clifford/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/clifford/default.nix b/pkgs/development/python-modules/clifford/default.nix
index bf44cbf3c453..6a590af483a7 100644
--- a/pkgs/development/python-modules/clifford/default.nix
+++ b/pkgs/development/python-modules/clifford/default.nix
@@ -70,5 +70,8 @@ buildPythonPackage rec {
     changelog = "https://github.com/pygae/clifford/releases/tag/v${version}";
     license = licenses.bsd3;
     maintainers = with maintainers; [ ];
+    # Broken with numba >= 0.54
+    # see https://github.com/pygae/clifford/issues/430
+    broken = versionAtLeast numba.version "0.58";
   };
 }
