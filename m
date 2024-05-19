From: "Johann Wagner" <johann@wagnerdevelopment.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/librenms: Adding db seed to have admin role
Date: Sun, 19 May 2024 05:14:16 +0000
Message-ID: <312805.patch.cde2ec33131f@nixpkgs.nixlore.dev>
In-Reply-To: <312805@nixpkgs.nixlore.dev>
References: <312805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312805/commits/cde2ec33131fcfe5d27eef6a48102f1390871ac4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/librenms.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/librenms.nix b/nixos/tests/librenms.nix
index 5a32b62e1409..14035a01ce87 100644
--- a/nixos/tests/librenms.nix
+++ b/nixos/tests/librenms.nix
@@ -50,6 +50,9 @@ in
         API_USER_NAME=api
         API_TOKEN=${api_token} # random md5 hash
 
+        # seeding database to get the admin roles
+        ${pkgs.librenms}/artisan db:seed --force --no-interaction
+
         # we don't need to know the password, it just has to exist
         API_USER_PASS=$(${pkgs.pwgen}/bin/pwgen -s 64 1)
         ${pkgs.librenms}/artisan user:add $API_USER_NAME -r admin -p $API_USER_PASS
