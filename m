From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.ward: marks as broken
Date: Wed, 22 May 2024 13:07:18 +0000
Message-ID: <313674.patch.2bd7127febd3@nixpkgs.nixlore.dev>
In-Reply-To: <313674@nixpkgs.nixlore.dev>
References: <313674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313674/commits/2bd7127febd3e6c64699a2e288a05f36d70b14e5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Old requirements (cucumber-tag-expressions and rich)
https://github.com/darrenburns/ward/issues/380
---
 pkgs/development/python-modules/ward/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/ward/default.nix b/pkgs/development/python-modules/ward/default.nix
index b1f7345f8413..d7349e17ec65 100644
--- a/pkgs/development/python-modules/ward/default.nix
+++ b/pkgs/development/python-modules/ward/default.nix
@@ -56,5 +56,8 @@ buildPythonPackage rec {
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
     mainProgram = "ward";
+    # Old requirements (cucumber-tag-expressions and rich)
+    # https://github.com/darrenburns/ward/issues/380
+    broken = versionAtLeast rich.version "13.0.0";
   };
 }
