From: "Matthieu Barthel" <matthieu@imatt.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/doc/postal: init
Date: Tue, 11 Mar 2025 09:41:42 +0000
Message-ID: <388939.patch.eccaa2c26082@nixpkgs.nixlore.dev>
In-Reply-To: <388939@nixpkgs.nixlore.dev>
References: <388939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388939/commits/eccaa2c260827407aee46f90554db62a8a25f6c7
X-GitHub-Login: MatthieuBarthel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/redirects.json        | 15 +++++
 nixos/modules/services/mail/postal.md  | 81 ++++++++++++++++++++++++++
 nixos/modules/services/mail/postal.nix |  1 +
 3 files changed, 97 insertions(+)
 create mode 100644 nixos/modules/services/mail/postal.md

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 18e838bc3b12..2924c05013d0 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -496,6 +496,21 @@
   "module-services-networking-pihole-ftl-configuration-multiple-interfaces": [
     "index.html#module-services-networking-pihole-ftl-configuration-multiple-interfaces"
   ],
+  "module-services-postal": [
+    "index.html#module-services-postal"
+  ],
+  "module-services-postal-minimal-example": [
+    "index.html#module-services-postal-minimal-example"
+  ],
+  "module-services-postal-basic-usage": [
+    "index.html#module-services-postal-basic-usage"
+  ],
+  "module-services-create-user-from-cli": [
+    "index.html#module-services-create-user-from-cli"
+  ],
+  "module-services-postal-emails-deliverability": [
+    "index.html#module-services-postal-emails-deliverability"
+  ],
   "module-services-strfry": [
     "index.html#module-services-strfry"
   ],
diff --git a/nixos/modules/services/mail/postal.md b/nixos/modules/services/mail/postal.md
new file mode 100644
index 000000000000..e70cace02b8a
--- /dev/null
+++ b/nixos/modules/services/mail/postal.md
@@ -0,0 +1,81 @@
+# Postal {#module-services-postal}
+
+[Postal](https://github.com/postalserver/postal) is an open source mail
+delivery platform for incoming & outgoing e-mail.
+
+## Minimal example {#module-services-postal-minimal-example}
+
+Here is a minimal example, running SMTP and HTTP without security layer:
+
+```nix
+{
+  services.postal = {
+    enable = true;
+    domain = "localhost";
+
+    # Enable and configure nginx
+    nginx = { };
+
+    # Open ports 25 and 80
+    openFirewall = true;
+  };
+}
+```
+
+## Basic usage {#module-services-postal-basic-usage}
+
+Start by setting up your [domain and DNS](https://docs.postalserver.io/getting-started/dns-configuration).
+
+[Postal configuration](https://docs.postalserver.io/getting-started/configuration) can be defined via
+option [`services.postal.settings`](#opt-services.postal.settings).
+
+Secrets should be defined in [`services.postal.environmentFile`](#opt-services.postal.environmentFile),
+using a secrets management solution like sops-nix. No secret is mandatory, but it's recommended to set
+`RAILS_MASTER_KEY`.
+
+```nix
+{
+  services.postal = {
+    enable = true;
+    domain = "postal.example.com";
+
+    # Enable and configure nginx, with TLS for web and smtp services
+    enableACME = true;
+    nginx = { };
+
+    # Open ports 80, 443 and 587
+    openFirewall = true;
+
+    # Secrets should be provided here
+    # environmentFile =
+
+    # Example to configure postal to use itsef to send emails (not mandatory).
+    # You will need to complete this configuration once you have created SMTP
+    # credentials from the Postal's GUI. Use `environmentFile` to set SMTP_PASSWORD.
+    settings.smtp = {
+      host = "postal.example.com";
+      from_address = "postal@example.com";
+    };
+  };
+
+  # Needed because we enabled ACME
+  security.acme = {
+    acceptTerms = true;
+    defaults.email = "info@example.com";
+  };
+}
+```
+
+## Create user from the Postal CLI {#module-services-create-user-from-cli}
+
+Once installed, Postal's CLI will let you create an initial user:
+
+```sh
+postal make-user
+```
+
+## Emails deliverability {#module-services-postal-emails-deliverability}
+
+To have good email deliverability, you need to maintain your
+IP reputation and ensure your configuration is set up correctly.
+Tools like mail-tester.com can help identify misconfigurations.
diff --git a/nixos/modules/services/mail/postal.nix b/nixos/modules/services/mail/postal.nix
index c2fd4b540b8f..cf0446c2469d 100644
--- a/nixos/modules/services/mail/postal.nix
+++ b/nixos/modules/services/mail/postal.nix
@@ -627,5 +627,6 @@ in
 
   meta = {
     inherit (pkgs.postal.meta) maintainers;
+    doc = ./postal.md;
   };
 }
