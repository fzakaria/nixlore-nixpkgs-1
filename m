From: "Jonas Sander" <29028262+Jonas-Sander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] Add `manageScriptPackage` to paperless.nix
Date: Fri, 09 May 2025 15:00:18 +0000
Message-ID: <405610.patch.be7d61533beb@nixpkgs.nixlore.dev>
In-Reply-To: <405610@nixpkgs.nixlore.dev>
References: <405610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405610/commits/be7d61533beb785c12419b351df493b7f58ca24a
X-GitHub-Login: Jonas-Sander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/paperless.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
index 0a0af6807be8..e94038641878 100644
--- a/nixos/modules/services/misc/paperless.nix
+++ b/nixos/modules/services/misc/paperless.nix
@@ -366,11 +366,22 @@ in
         Whether to configure Tika and Gotenberg to process Office and e-mail files with OCR.
       '';
     };
+
+    manageScriptPackage = lib.mkOption {
+      type = lib.types.package;
+      readOnly = true;
+      description = ''
+        The package derivation for the `paperless-manage` wrapper script.
+        Useful for other modules that need to add this specific script to a service's PATH.
+        This is automatically set when `services.paperless.enable` is true.
+      '';
+    };
   };
 
   config = lib.mkIf cfg.enable (
     lib.mkMerge [
       {
+        services.paperless.manageScriptPackage = manage;
         environment.systemPackages = [ manage ];
 
         services.redis.servers.paperless.enable = lib.mkIf enableRedis true;
