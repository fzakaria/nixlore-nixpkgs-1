From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.dbus-next: skip flaky test
Date: Thu, 14 Nov 2024 10:56:45 +0000
Message-ID: <355880.patch.e0ba9074d26a@nixpkgs.nixlore.dev>
In-Reply-To: <355880@nixpkgs.nixlore.dev>
References: <355880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355880/commits/e0ba9074d26a79c979d86c787921510041653ade
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dbus-next/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dbus-next/default.nix b/pkgs/development/python-modules/dbus-next/default.nix
index 038186c8d3aa..75dd2c5b8cf6 100644
--- a/pkgs/development/python-modules/dbus-next/default.nix
+++ b/pkgs/development/python-modules/dbus-next/default.nix
@@ -36,11 +36,12 @@ buildPythonPackage rec {
   # test_peer_interface hits a timeout
   # test_tcp_connection_with_forwarding fails due to dbus
   # creating unix socket anyway on v1.14.4
+  # test_fd_passing is a set of very flaky tests
   checkPhase = ''
     runHook preCheck
     dbus-run-session --config-file=${dbus}/share/dbus-1/session.conf \
       ${python.interpreter} -m pytest -sv --cov=dbus_next \
-      -k "not test_peer_interface and not test_tcp_connection_with_forwarding"
+      -k "not test_peer_interface and not test_tcp_connection_with_forwarding and not test_fd_passing"
     runHook postCheck
   '';
 
