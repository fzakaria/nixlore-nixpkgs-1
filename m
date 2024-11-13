From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/redmine: Precompile assets during pre-start phase
Date: Wed, 13 Nov 2024 21:55:50 +0000
Message-ID: <355760.patch.3c341a1df3cc@nixpkgs.nixlore.dev>
In-Reply-To: <355760@nixpkgs.nixlore.dev>
References: <355760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355760/commits/3c341a1df3ccececabde03af7a186b88add23010
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/services/misc/redmine.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/redmine.nix b/nixos/modules/services/misc/redmine.nix
index 44b7c045c339..913eb3e4daec 100644
--- a/nixos/modules/services/misc/redmine.nix
+++ b/nixos/modules/services/misc/redmine.nix
@@ -488,6 +488,7 @@ in
         ${bundle} exec rake db:migrate
         ${bundle} exec rake redmine:plugins:migrate
         ${bundle} exec rake redmine:load_default_data
+        ${bundle} exec rake assets:precompile
       '';
 
       serviceConfig = {
