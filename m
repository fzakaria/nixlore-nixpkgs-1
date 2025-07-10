From: "Saterfield990" <traysaterfield@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.rdkafka: 6.0.3 -> 6.0.4
Date: Thu, 10 Jul 2025 09:06:14 +0000
Message-ID: <423991.patch.d4780ca586e7@nixpkgs.nixlore.dev>
In-Reply-To: <423991@nixpkgs.nixlore.dev>
References: <423991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423991/commits/d4780ca586e7102dc17c6cdc562d17b9d7ecf89a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/rdkafka/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/php-packages/rdkafka/default.nix b/pkgs/development/php-packages/rdkafka/default.nix
index fb52628ea643..d7cd9e89b813 100644
--- a/pkgs/development/php-packages/rdkafka/default.nix
+++ b/pkgs/development/php-packages/rdkafka/default.nix
@@ -7,9 +7,8 @@
 
 buildPecl {
   pname = "rdkafka";
-
-  version = "6.0.3";
-  sha256 = "sha256-Euqrl21JaX4x8WOLR4ietexhrbdYcIlBESsVf47H3Ug=";
+  version = "6.0.4";
+  hash = "sha256-DZc5YxOjFnruSZqVFtqFzKJa+Y5fS1XaxVVBAJvzWlk=";
 
   buildInputs = [
     rdkafka
@@ -21,10 +20,10 @@ buildPecl {
       --replace-fail 'SEARCH_PATH="/usr/local /usr"' 'SEARCH_PATH=${lib.getInclude rdkafka}'
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Kafka client based on librdkafka";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     homepage = "https://github.com/arnaud-lb/php-rdkafka";
-    teams = [ teams.php ];
+    teams = [ lib.teams.php ];
   };
 }
