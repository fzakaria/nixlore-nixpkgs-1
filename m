From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/56] nixos/services.wgautomesh: fmt
Date: Tue, 27 Aug 2024 19:58:51 +0000
Message-ID: <337780.patch.0949986d5e1e@nixpkgs.nixlore.dev>
In-Reply-To: <337780@nixpkgs.nixlore.dev>
References: <337780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337780/commits/0949986d5e1ec3edde0d474a631c5514522422d6
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/wgautomesh.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/wgautomesh.nix b/nixos/modules/services/networking/wgautomesh.nix
index 19b0e8b0d73b..54eded2c807c 100644
--- a/nixos/modules/services/networking/wgautomesh.nix
+++ b/nixos/modules/services/networking/wgautomesh.nix
@@ -12,7 +12,9 @@ let
     # if value is null
     settingsFormat.generate "wgautomesh-config.toml" (
       lib.filterAttrs (k: v: v != null) (
-        lib.mapAttrs (k: v: if k == "peers" then map (e: lib.filterAttrs (k: v: v != null) e) v else v) cfg.settings
+        lib.mapAttrs (
+          k: v: if k == "peers" then map (e: lib.filterAttrs (k: v: v != null) e) v else v
+        ) cfg.settings
       )
     );
   runtimeConfigFile =
