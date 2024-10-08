From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nginx: Use placeholders which play nicely with Bash
Date: Tue, 08 Oct 2024 10:16:43 +0000
Message-ID: <347266.patch.fef047eba57c@nixpkgs.nixlore.dev>
In-Reply-To: <347266@nixpkgs.nixlore.dev>
References: <347266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347266/commits/fef047eba57cf8b334cab3ac9bf37e7f7ff57c9d
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`<` and `>` are redirection operators.
---
 nixos/modules/services/web-servers/nginx/location-options.nix | 2 +-
 nixos/modules/services/web-servers/nginx/vhost-options.nix    | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/location-options.nix b/nixos/modules/services/web-servers/nginx/location-options.nix
index 8cefd481d3f9..0638184469f7 100644
--- a/nixos/modules/services/web-servers/nginx/location-options.nix
+++ b/nixos/modules/services/web-servers/nginx/location-options.nix
@@ -30,7 +30,7 @@ with lib;
       default = null;
       description = ''
         Basic Auth password file for a vhost.
-        Can be created via: {command}`htpasswd -c <filename> <username>`.
+        Can be created via: {command}`htpasswd -c FILENAME USERNAME`.
 
         WARNING: The generate file contains the users' passwords in a
         non-cryptographically-securely hashed way.
diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
index 24fcb101c910..51556eed3749 100644
--- a/nixos/modules/services/web-servers/nginx/vhost-options.nix
+++ b/nixos/modules/services/web-servers/nginx/vhost-options.nix
@@ -345,7 +345,7 @@ with lib;
       default = null;
       description = ''
         Basic Auth password file for a vhost.
-        Can be created via: {command}`htpasswd -c <filename> <username>`.
+        Can be created via: {command}`htpasswd -c FILENAME USERNAME`.
 
         WARNING: The generate file contains the users' passwords in a
         non-cryptographically-securely hashed way.
