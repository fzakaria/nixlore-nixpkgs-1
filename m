From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cupsd: fix shellcheck findings with enableStrictShellChecks enabled
Date: Sat, 19 Oct 2024 18:03:25 +0000
Message-ID: <349831.patch.3b6564bc9087@nixpkgs.nixlore.dev>
In-Reply-To: <349831@nixpkgs.nixlore.dev>
References: <349831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349831/commits/3b6564bc90876112ab1699be5a515d887682b6a2
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/printing/cupsd.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/printing/cupsd.nix b/nixos/modules/services/printing/cupsd.nix
index a1fb0b3951e4..78f3438bbf47 100644
--- a/nixos/modules/services/printing/cupsd.nix
+++ b/nixos/modules/services/printing/cupsd.nix
@@ -384,14 +384,14 @@ in
         preStart = lib.optionalString cfg.stateless ''
           rm -rf /var/cache/cups /var/lib/cups /var/spool/cups
         '' + ''
-            mkdir -m 0700 -p /var/cache/cups
-            mkdir -m 0700 -p /var/spool/cups
-            mkdir -m 0755 -p ${cfg.tempDir}
+            mkdir -m 0700 /var/cache/cups || true
+            mkdir -m 0700 /var/spool/cups || true
+            mkdir -m 0755 ${cfg.tempDir} || true
 
-            mkdir -m 0755 -p /var/lib/cups
+            mkdir -m 0755 /var/lib/cups || true
             # While cups will automatically create self-signed certificates if accessed via TLS,
             # this directory to store the certificates needs to be created manually.
-            mkdir -m 0700 -p /var/lib/cups/ssl
+            mkdir -m 0700 /var/lib/cups/ssl || true
 
             # Backwards compatibility
             if [ ! -L /etc/cups ]; then
