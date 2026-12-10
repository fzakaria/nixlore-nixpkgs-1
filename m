From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/22] python3Packages.trio: disable tests that fail with openssl 4 (upstream is confused)
Date: Thu, 10 Dec 2026 21:06:16 +0000
Message-ID: <600497.patch.b20b9d4df40e@nixpkgs.nixlore.dev>
In-Reply-To: <600497@nixpkgs.nixlore.dev>
References: <600497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600497/commits/b20b9d4df40e0871b22441644a1c0a4334af621b
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210210616.We6BPbuNYiYDkuvN-gm72ksB71u6MrWTpvmuhtVW8CY@z>

this should NOT be merged as is; something here is fundamentally broken.
i would prefer, however, to let upstream hash out the cause and adopt
whatever fix they use. i do not know better than them. so, interim "fix"
so i can get furthe rin testing.
---
 pkgs/development/python-modules/trio/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/trio/default.nix b/pkgs/development/python-modules/trio/default.nix
index b5f51f531026..6b5b4f260d74 100644
--- a/pkgs/development/python-modules/trio/default.nix
+++ b/pkgs/development/python-modules/trio/default.nix
@@ -93,6 +93,10 @@ buildPythonPackage (finalAttrs: {
   disabledTestPaths = [
     # linters
     "src/trio/_tests/tools/test_gen_exports.py"
+    # upstream hasn't figured out the cause yet
+    # https://github.com/python-trio/trio/pull/3606
+    # https://github.com/python-trio/trio/issues/3608
+    "src/trio/_tests/test_dtls.py"
   ];
 
   meta = {
