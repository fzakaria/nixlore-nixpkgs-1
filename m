From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.dovecot: fix eval
Date: Sat, 07 Jun 2025 13:18:16 +0000
Message-ID: <414745.patch.e304a8352a36@nixpkgs.nixlore.dev>
In-Reply-To: <414745@nixpkgs.nixlore.dev>
References: <414745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414745/commits/e304a8352a3664aa972a4d740d4f8aefbb89a3b4
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/dovecot.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/dovecot.nix b/nixos/tests/dovecot.nix
index cd17234980f5..66b62cba1117 100644
--- a/nixos/tests/dovecot.nix
+++ b/nixos/tests/dovecot.nix
@@ -12,7 +12,6 @@ import ./make-test-python.nix {
           "imap"
           "pop3"
         ];
-        modules = [ pkgs.dovecot_pigeonhole ];
         mailUser = "vmail";
         mailGroup = "vmail";
       };
@@ -75,6 +74,7 @@ import ./make-test-python.nix {
 
         in
         [
+          pkgs.dovecot_pigeonhole
           sendTestMail
           sendTestMailViaDeliveryAgent
           testImap
