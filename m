From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/53] nixos/services.privoxy: fmt
Date: Mon, 02 Dec 2024 23:42:05 +0000
Message-ID: <361256.patch.30aae7a2af5f@nixpkgs.nixlore.dev>
In-Reply-To: <361256@nixpkgs.nixlore.dev>
References: <361256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361256/commits/30aae7a2af5f81875bb4feaa87b3ed8dfe624c32
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/privoxy.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/privoxy.nix b/nixos/modules/services/networking/privoxy.nix
index f18b6fb50e8c..7afb3ec4c0fe 100644
--- a/nixos/modules/services/networking/privoxy.nix
+++ b/nixos/modules/services/networking/privoxy.nix
@@ -158,7 +158,9 @@ in
           # This must come after all other entries, in order to override the
           # other actions/filters installed by Privoxy or the user.
           apply =
-            x: x ++ lib.optional (cfg.userActions != "") (toString (pkgs.writeText "user.actions" cfg.userActions));
+            x:
+            x
+            ++ lib.optional (cfg.userActions != "") (toString (pkgs.writeText "user.actions" cfg.userActions));
           default = [
             "match-all.action"
             "default.action"
@@ -173,7 +175,8 @@ in
           type = lib.types.listOf lib.types.str;
           default = [ "default.filter" ];
           apply =
-            x: x ++ lib.optional (cfg.userFilters != "") (toString (pkgs.writeText "user.filter" cfg.userFilters));
+            x:
+            x ++ lib.optional (cfg.userFilters != "") (toString (pkgs.writeText "user.filter" cfg.userFilters));
           description = ''
             List of paths to Privoxy filter files. These paths may either be
             absolute or relative to the privoxy configuration directory.
