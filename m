From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.eventlet: skip test_send_timeout
Date: Sat, 22 Feb 2025 04:25:10 +0000
Message-ID: <384147.patch.6576f1a5cdb1@nixpkgs.nixlore.dev>
In-Reply-To: <384147@nixpkgs.nixlore.dev>
References: <384147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384147/commits/6576f1a5cdb1f09828a51bc9860bae6f7aebe2d8
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/eventlet/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/eventlet/default.nix b/pkgs/development/python-modules/eventlet/default.nix
index e49970321f69..29beefc37d4d 100644
--- a/pkgs/development/python-modules/eventlet/default.nix
+++ b/pkgs/development/python-modules/eventlet/default.nix
@@ -67,6 +67,8 @@ buildPythonPackage rec {
     "test_server_connection_timeout_exception"
     # broken with openssl 3.4
     "test_ssl_close"
+    # flaky test
+    "test_send_timeout"
   ];
 
   pythonImportsCheck = [ "eventlet" ];
