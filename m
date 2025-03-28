From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixosTests.discourse: fix after dovecot2 change
Date: Fri, 28 Mar 2025 22:37:10 +0000
Message-ID: <394129.patch.9d02f876c432@nixpkgs.nixlore.dev>
In-Reply-To: <394129@nixpkgs.nixlore.dev>
References: <394129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394129/commits/9d02f876c4326b06ada6ed11052357d7f355ecac
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/discourse.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/tests/discourse.nix b/nixos/tests/discourse.nix
index 3accebe8f31f..58bbd961ede7 100644
--- a/nixos/tests/discourse.nix
+++ b/nixos/tests/discourse.nix
@@ -104,7 +104,6 @@ import ./make-test-python.nix (
         services.dovecot2 = {
           enable = true;
           protocols = [ "imap" ];
-          modules = [ pkgs.dovecot_pigeonhole ];
         };
 
         services.postfix = {
