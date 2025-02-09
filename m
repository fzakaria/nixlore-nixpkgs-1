From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] python3Packages.uvloop: avoid test_dns (on darwin)
Date: Sun, 09 Feb 2025 22:26:46 +0000
Message-ID: <380742.patch.4e5627e01c11@nixpkgs.nixlore.dev>
In-Reply-To: <380742@nixpkgs.nixlore.dev>
References: <380742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380742/commits/4e5627e01c11e7d8917f86d27d56755d96f288cc
X-GitHub-Login: AaronVerDow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example issues:
https://hydra.nixos.org/build/286095873/nixlog/2/tail

(cherry picked from commit e3ad49cbc42c2afcaa30de300e58d142effd03cc)
Only applied on darwin, as linux is probably safe (+avoid rebuilds).
---
 pkgs/development/python-modules/uvloop/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/uvloop/default.nix b/pkgs/development/python-modules/uvloop/default.nix
index 8ef7730047d5..98118537bddf 100644
--- a/pkgs/development/python-modules/uvloop/default.nix
+++ b/pkgs/development/python-modules/uvloop/default.nix
@@ -69,6 +69,8 @@ buildPythonPackage rec {
       "--deselect=tests/test_fs_event.py::Test_UV_FS_EVENT_RENAME::test_fs_event_rename"
       # Broken: https://github.com/NixOS/nixpkgs/issues/160904
       "--deselect=tests/test_context.py::Test_UV_Context::test_create_ssl_server_manual_connection_lost"
+      # Pointless and flaky (depending on the sandbox perhaps)
+      "--deselect=tests/test_dns.py"
     ];
 
   disabledTestPaths = [
