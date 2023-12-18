From: "Daniel Thwaites" <danthwaites30@btinternet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nextcloud: set correct MIME type for .mjs files
Date: Mon, 18 Dec 2023 10:07:56 +0000
Message-ID: <275169.patch.c44f8fe4a048@nixpkgs.nixlore.dev>
In-Reply-To: <275169@nixpkgs.nixlore.dev>
References: <275169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275169/commits/c44f8fe4a0481ef177d16a36a0a4572f4c95e229
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 292c74c7a92efe45cfdfc091fb48d8c575346a95)
---
 nixos/modules/services/web-apps/nextcloud.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index e3529ed4d95b..ca40678e9e50 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -1139,6 +1139,9 @@ in {
             try_files $uri /index.php$request_uri;
             expires 6M;
             access_log off;
+            location ~ \.mjs$ {
+              default_type text/javascript;
+            }
             location ~ \.wasm$ {
               default_type application/wasm;
             }
