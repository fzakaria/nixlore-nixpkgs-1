From: "Evie Ciobanu" <me@eevie.ro>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] peroxide: add certificate-name as an option
Date: Tue, 24 Oct 2023 12:22:21 +0000
Message-ID: <263127.patch.fc311368f6a2@nixpkgs.nixlore.dev>
In-Reply-To: <263127@nixpkgs.nixlore.dev>
References: <263127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263127/commits/fc311368f6a2fe5309b6fa0918d34616c9dc5a5c
X-GitHub-Login: eviefp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/peroxide.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/peroxide.nix b/nixos/modules/services/networking/peroxide.nix
index 885ee1d96cd0..8eaf6a245f1d 100644
--- a/nixos/modules/services/networking/peroxide.nix
+++ b/nixos/modules/services/networking/peroxide.nix
@@ -23,6 +23,15 @@ in
       description = lib.mdDoc "Only log messages of this priority or higher.";
     };
 
+    certificate-name = mkOption {
+      type = types.str;
+      default = "nixos";
+      description = lib.mdDoc ''
+        The C/N to use when generating the self-signed certificate. It should generally
+        be the hostname of the machine.
+      '';
+    };
+
     settings = mkOption {
       type = types.submodule {
         freeformType = settingsFormat.type;
@@ -103,7 +112,7 @@ in
         if [[ ! -e "${cfg.settings.X509Key}" && ! -e "${cfg.settings.X509Cert}" ]]; then
             ${cfg.package}/bin/peroxide-cfg -action gen-x509 \
               -x509-org 'N/A' \
-              -x509-cn 'nixos' \
+              -x509-cn '${cfg.certificate-name}' \
               -x509-cert "${cfg.settings.X509Cert}" \
               -x509-key "${cfg.settings.X509Key}"
         fi
