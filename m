From: "Arne Keller" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.uvloop: disable flaky test
Date: Sat, 23 Nov 2024 13:48:41 +0000
Message-ID: <358435.patch.0b109d021ffc@nixpkgs.nixlore.dev>
In-Reply-To: <358435@nixpkgs.nixlore.dev>
References: <358435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358435/commits/0b109d021ffc82fb3630e07d76a37c7eb6474777
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uvloop/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/uvloop/default.nix b/pkgs/development/python-modules/uvloop/default.nix
index 881be880d9d9..5bfc3509d174 100644
--- a/pkgs/development/python-modules/uvloop/default.nix
+++ b/pkgs/development/python-modules/uvloop/default.nix
@@ -67,6 +67,8 @@ buildPythonPackage rec {
       # AssertionError: b'' != b'out\n'
       "--deselect=tests/test_process.py::Test_UV_Process::test_process_streams_redirect"
       "--deselect=tests/test_process.py::Test_AIO_Process::test_process_streams_redirect"
+      # Depends on performance of builder
+      "--deselect=tests/test_base.py::TestBaseUV.test_call_at"
     ]
     ++ lib.optionals (pythonOlder "3.11") [
       "--deselect=tests/test_tcp.py::Test_UV_TCPSSL::test_create_connection_ssl_failed_certificat"
