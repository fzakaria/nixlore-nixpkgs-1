From: "name_snrl" <Demogorgon-74@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/geoclue2: disable autostart service
Date: Sat, 21 Oct 2023 22:49:43 +0000
Message-ID: <262625.patch.4e395c26e085@nixpkgs.nixlore.dev>
In-Reply-To: <262625@nixpkgs.nixlore.dev>
References: <262625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262625/commits/4e395c26e0858a5b8c4c86a8da404a1259af01d5
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/geoclue2.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
index b04f46c26a56..7f67e4843fa0 100644
--- a/nixos/modules/services/desktops/geoclue2.nix
+++ b/nixos/modules/services/desktops/geoclue2.nix
@@ -211,6 +211,8 @@ in
     # this needs to run as a user service, since it's associated with the
     # user who is making the requests
     systemd.user.services = mkIf cfg.enableDemoAgent {
+      "app-geoclue\\x2ddemo\\x2dagent@autostart".enable =
+        !lib.any (x: x == "/etc/xdg/autostart") config.environment.pathsToLink;
       geoclue-agent = {
         description = "Geoclue agent";
         # this should really be `partOf = [ "geoclue.service" ]`, but
