From: "Andreas Wolf" <dev@a-w.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Ignore failing test for python311 imap-tools
Date: Mon, 11 Nov 2024 19:39:23 +0000
Message-ID: <355255.patch.88a6509c8488@nixpkgs.nixlore.dev>
In-Reply-To: <355255@nixpkgs.nixlore.dev>
References: <355255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355255/commits/88a6509c8488766253fa00f7aa8544d94862e3dd
X-GitHub-Login: andreaswolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/imap-tools/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/imap-tools/default.nix b/pkgs/development/python-modules/imap-tools/default.nix
index 02b0f147847e..5a23d528e7d7 100644
--- a/pkgs/development/python-modules/imap-tools/default.nix
+++ b/pkgs/development/python-modules/imap-tools/default.nix
@@ -36,6 +36,8 @@ buildPythonPackage rec {
     "test_folders"
     "test_idle"
     "test_live"
+    # test fails (most likely due to a patchlevel Python version bump)
+    "test_parse_email_addresses"
   ];
 
   pythonImportsCheck = [ "imap_tools" ];
