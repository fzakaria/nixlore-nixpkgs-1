From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.atenpdu: mark as broken for pysnmp < 7
Date: Mon, 19 May 2025 18:52:00 +0000
Message-ID: <408824.patch.e191bd4f4168@nixpkgs.nixlore.dev>
In-Reply-To: <408824@nixpkgs.nixlore.dev>
References: <408824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408824/commits/e191bd4f41689bae90a359d1576d5915e67eabd1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/atenpdu/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/atenpdu/default.nix b/pkgs/development/python-modules/atenpdu/default.nix
index b34b1c46c1ad..0ab5b86e94c9 100644
--- a/pkgs/development/python-modules/atenpdu/default.nix
+++ b/pkgs/development/python-modules/atenpdu/default.nix
@@ -39,5 +39,6 @@ buildPythonPackage rec {
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
     mainProgram = "pductl";
+    broken = versionAtLeast pysnmp.version "7";
   };
 }
