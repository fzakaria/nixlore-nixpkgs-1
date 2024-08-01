From: "euxane" <euxane.trangirard@pacien.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos/fcgiwrap: add security advisory links to messages
Date: Thu, 01 Aug 2024 05:47:13 +0000
Message-ID: <331465.patch.8931f18bfaf7@nixpkgs.nixlore.dev>
In-Reply-To: <331465@nixpkgs.nixlore.dev>
References: <331465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331465/commits/8931f18bfaf75e25009b9028657e18de334fe2c5
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/cgit.nix      | 2 +-
 nixos/modules/services/web-servers/fcgiwrap.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/cgit.nix b/nixos/modules/services/networking/cgit.nix
index 6f15e92aa2c4..c4ecc86c1235 100644
--- a/nixos/modules/services/networking/cgit.nix
+++ b/nixos/modules/services/networking/cgit.nix
@@ -178,7 +178,7 @@ in
     warnings = flatten (flip mapAttrsToList cfgs (inst: cfg:
       optional (cfg.user == "root") ''
         `services.cgit.${inst}` is configured to run as root.
-        This has security implications: <TODO: advisory link>.
+        This has security implications. See advisory: https://discourse.nixos.org/t/51419
         It is recommended to set an unprivileged user explicitly.
         This default user will be set to "cgit" in NixOS 24.11.
       ''
diff --git a/nixos/modules/services/web-servers/fcgiwrap.nix b/nixos/modules/services/web-servers/fcgiwrap.nix
index 290bcfd9b65c..1c89ae261bee 100644
--- a/nixos/modules/services/web-servers/fcgiwrap.nix
+++ b/nixos/modules/services/web-servers/fcgiwrap.nix
@@ -11,7 +11,7 @@ let
   '';
   securityWarning = ''
     The fcgiwrap module is configured with a global shared instance.
-    This has security implications: <TODO: advisory link>.
+    This has security implications. See advisory: https://discourse.nixos.org/t/51419
     Isolated instances should instead be configured through `services.fcgiwrap.instances.*'.
     The global options at `services.fcgiwrap.*` will be removed in NixOS 24.11.
   '';
