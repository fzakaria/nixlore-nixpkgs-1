From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/99] python313Packages.dbus-next: migrate to pytest-cov-stub
Date: Mon, 02 Jun 2025 04:02:41 +0000
Message-ID: <413119.patch.8b79709b6bb4@nixpkgs.nixlore.dev>
In-Reply-To: <413119@nixpkgs.nixlore.dev>
References: <413119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413119/commits/8b79709b6bb4f7e88400ac61f3c4e281876c7c78
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dbus-next/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/dbus-next/default.nix b/pkgs/development/python-modules/dbus-next/default.nix
index b73691b3ca24..ea9add04940d 100644
--- a/pkgs/development/python-modules/dbus-next/default.nix
+++ b/pkgs/development/python-modules/dbus-next/default.nix
@@ -6,7 +6,6 @@
   setuptools,
   dbus,
   pytest,
-  pytest-cov-stub,
   pytest-asyncio,
   pytest-timeout,
 }:
@@ -28,7 +27,6 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     dbus
     pytest
-    pytest-cov-stub
     pytest-asyncio
     pytest-timeout
   ];
@@ -42,7 +40,7 @@ buildPythonPackage rec {
   checkPhase = ''
     runHook preCheck
     dbus-run-session --config-file=${dbus}/share/dbus-1/session.conf \
-      ${python.interpreter} -m pytest -sv --cov=dbus_next \
+      ${python.interpreter} -m pytest -sv \
       -k "not test_peer_interface and not test_tcp_connection_with_forwarding"
     runHook postCheck
   '';
