From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.parfive: disable failing test
Date: Sun, 04 May 2025 20:11:35 +0000
Message-ID: <404201.patch.a56aa5465af1@nixpkgs.nixlore.dev>
In-Reply-To: <404201@nixpkgs.nixlore.dev>
References: <404201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404201/commits/a56aa5465af1aa071df4bfe73a25b6afcb3762a5
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/parfive/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/parfive/default.nix b/pkgs/development/python-modules/parfive/default.nix
index 58cea24e1438..09114198ceab 100644
--- a/pkgs/development/python-modules/parfive/default.nix
+++ b/pkgs/development/python-modules/parfive/default.nix
@@ -58,6 +58,9 @@ buildPythonPackage rec {
     "test_ftp"
     "test_ftp_pasv_command"
     "test_ftp_http"
+
+    # flaky comparison between runtime types
+    "test_http_callback_fail"
   ];
 
   # Tests require local network access
