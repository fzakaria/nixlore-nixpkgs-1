From: "TheRealGramdalf" <gramdalftech@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/kanidm: fix systemd service type
Date: Mon, 26 Aug 2024 18:26:09 +0000
Message-ID: <337527.patch.5a1e87739442@nixpkgs.nixlore.dev>
In-Reply-To: <337527@nixpkgs.nixlore.dev>
References: <337527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337527/commits/5a1e87739442a615514a92606c5c1136be1fec02
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/kanidm.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
index eb32e6a3e632..cf2fffac3f5d 100644
--- a/nixos/modules/services/security/kanidm.nix
+++ b/nixos/modules/services/security/kanidm.nix
@@ -67,8 +67,13 @@ let
   ) [ ];
 
   defaultServiceConfig = {
+    # Setting the type to notify enables additional healthchecks, ensuring units
+    # after and requiring kanidm-* wait for it to complete startup
+    Type = "notify";
     BindReadOnlyPaths = [
       "/nix/store"
+      # For healthcheck notifications
+      "/run/systemd/notify"
       "-/etc/resolv.conf"
       "-/etc/nsswitch.conf"
       "-/etc/hosts"
