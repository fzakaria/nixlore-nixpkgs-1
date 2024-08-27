From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/53] nixos/services.merecat: fmt
Date: Tue, 27 Aug 2024 20:59:44 +0000
Message-ID: <337799.patch.96d56e190ffd@nixpkgs.nixlore.dev>
In-Reply-To: <337799@nixpkgs.nixlore.dev>
References: <337799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337799/commits/96d56e190ffd27e99a837bead6f08908d6443d9a
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/merecat.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/merecat.nix b/nixos/modules/services/web-servers/merecat.nix
index 4ffefb2c7eb8..8be8679b6107 100644
--- a/nixos/modules/services/web-servers/merecat.nix
+++ b/nixos/modules/services/web-servers/merecat.nix
@@ -11,7 +11,10 @@ let
       mkValueString =
         v:
         # In merecat.conf, booleans are "true" and "false"
-        if builtins.isBool v then if v then "true" else "false" else lib.generators.mkValueStringDefault { } v;
+        if builtins.isBool v then
+          if v then "true" else "false"
+        else
+          lib.generators.mkValueStringDefault { } v;
     } "=";
   };
   configFile = format.generate "merecat.conf" cfg.settings;
