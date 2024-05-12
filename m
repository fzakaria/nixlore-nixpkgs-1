From: "Luis-Licea" <Luis-Licea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] {nixos}localsend: Add pandapip1 as maintainer
Date: Sun, 12 May 2024 22:17:59 +0000
Message-ID: <311189.patch.e69e59cbced2@nixpkgs.nixlore.dev>
In-Reply-To: <311189@nixpkgs.nixlore.dev>
References: <311189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311189/commits/e69e59cbced22afdeebcd884ba41b1d2bce61e13
X-GitHub-Login: Luis-Licea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/localsend.nix               | 2 ++
 pkgs/applications/networking/localsend/default.nix | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/localsend.nix b/nixos/modules/programs/localsend.nix
index 5ad61a429479..47f54246a40f 100644
--- a/nixos/modules/programs/localsend.nix
+++ b/nixos/modules/programs/localsend.nix
@@ -21,4 +21,6 @@ in
     environment.systemPackages = [ pkgs.localsend ];
     networking.firewall.allowedTCPPorts = lib.optionals cfg.openFirewall [ firewallPort ];
   };
+
+  meta.maintainers = with lib.maintainers; [ pandapip1 ];
 }
diff --git a/pkgs/applications/networking/localsend/default.nix b/pkgs/applications/networking/localsend/default.nix
index be540d58da81..0a36cfa0c258 100644
--- a/pkgs/applications/networking/localsend/default.nix
+++ b/pkgs/applications/networking/localsend/default.nix
@@ -98,7 +98,7 @@ let
     homepage = "https://localsend.org/";
     license = licenses.mit;
     mainProgram = "localsend";
-    maintainers = with maintainers; [ sikmir linsui ];
+    maintainers = with maintainers; [ sikmir linsui pandapip1 ];
   };
 in
 if stdenv.isDarwin
