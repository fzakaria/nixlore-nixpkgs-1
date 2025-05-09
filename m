From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kanidm: notify -> notify-reload
Date: Fri, 09 May 2025 23:28:12 +0000
Message-ID: <405726.patch.a65e97ea7f49@nixpkgs.nixlore.dev>
In-Reply-To: <405726@nixpkgs.nixlore.dev>
References: <405726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405726/commits/a65e97ea7f49d76999b17c197beeebb222b7bb7c
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds systemd service reloading via the `notify-reload` service type.
---
 nixos/modules/services/security/kanidm.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
index 67b219595458..7dadc103f84a 100644
--- a/nixos/modules/services/security/kanidm.nix
+++ b/nixos/modules/services/security/kanidm.nix
@@ -83,7 +83,9 @@ let
   defaultServiceConfig = {
     # Setting the type to notify enables additional healthchecks, ensuring units
     # after and requiring kanidm-* wait for it to complete startup
-    Type = "notify";
+    Type =
+      # notify-reload adds service reloading support.
+      if lib.versionAtLeast (lib.getVersion cfg.package) "1.6.0" then "notify-reload" else "notify";
     BindReadOnlyPaths = [
       "/nix/store"
       # For healthcheck notifications
