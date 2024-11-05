From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gdm: automatically enable services.displayManager
Date: Tue, 05 Nov 2024 14:55:34 +0000
Message-ID: <353848.patch.0a785f6f426b@nixpkgs.nixlore.dev>
In-Reply-To: <353848@nixpkgs.nixlore.dev>
References: <353848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353848/commits/0a785f6f426b3bf4e9cae68613c5e1c27bcd4191
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/display-managers/gdm.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
index c454b110776b..5ec06767f51b 100644
--- a/nixos/modules/services/x11/display-managers/gdm.nix
+++ b/nixos/modules/services/x11/display-managers/gdm.nix
@@ -147,6 +147,9 @@ in
 
     services.displayManager =
       {
+        # Enable desktop session data
+        enable = true;
+
         environment = {
           GDM_X_SERVER_EXTRA_ARGS = toString
             (lib.filter (arg: arg != "-terminate") cfg.xserverArgs);
