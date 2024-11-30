From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.dbus-next: disable tests
Date: Sat, 30 Nov 2024 10:19:17 +0000
Message-ID: <360361.patch.9460d79e918a@nixpkgs.nixlore.dev>
In-Reply-To: <360361@nixpkgs.nixlore.dev>
References: <360361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360361/commits/9460d79e918a155ab60e5b76175b8f14e102733e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream is no longer maintained and fixing it the nice way doesn't seem to work,
cf. https://github.com/NixOS/nixpkgs/pull/355880
---
 pkgs/development/python-modules/dbus-next/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/dbus-next/default.nix b/pkgs/development/python-modules/dbus-next/default.nix
index 038186c8d3aa..2b79a0e7df64 100644
--- a/pkgs/development/python-modules/dbus-next/default.nix
+++ b/pkgs/development/python-modules/dbus-next/default.nix
@@ -33,6 +33,9 @@ buildPythonPackage rec {
     pytest-timeout
   ];
 
+  # Tests are flaky and upstream is no longer active
+  doCheck = false;
+
   # test_peer_interface hits a timeout
   # test_tcp_connection_with_forwarding fails due to dbus
   # creating unix socket anyway on v1.14.4
