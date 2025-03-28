From: "George Huebner" <george@feyor.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] ?pythonPackages.jeepney: disable test on darwin
Date: Fri, 28 Mar 2025 01:00:04 +0000
Message-ID: <393877.patch.1a14603097ed@nixpkgs.nixlore.dev>
In-Reply-To: <393877@nixpkgs.nixlore.dev>
References: <393877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393877/commits/1a14603097ed10350693c680d44ff38c7faba329
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jeepney/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/jeepney/default.nix b/pkgs/development/python-modules/jeepney/default.nix
index 2c03136b3372..7d4fd987a213 100644
--- a/pkgs/development/python-modules/jeepney/default.nix
+++ b/pkgs/development/python-modules/jeepney/default.nix
@@ -41,7 +41,7 @@ buildPythonPackage rec {
       async-timeout
     ];
 
-  checkPhase = ''
+  checkPhase = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
     runHook preCheck
 
     dbus-run-session --config-file=${dbus}/share/dbus-1/session.conf -- pytest ${lib.optionalString stdenv.hostPlatform.isDarwin "--ignore=jeepney/io/tests"}
