From: "Julio Tain Sueiras" <juliosueiras@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] Make assertion more explicit
Date: Sun, 10 Dec 2023 01:07:42 +0000
Message-ID: <273241.patch.1f40464e097c@nixpkgs.nixlore.dev>
In-Reply-To: <273241@nixpkgs.nixlore.dev>
References: <273241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273241/commits/1f40464e097c0e99ed25bf865e1081ce38ff9060
X-GitHub-Login: juliosueiras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/sysbox.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/sysbox.nix b/nixos/modules/virtualisation/sysbox.nix
index 350117736b91..da464d09596b 100644
--- a/nixos/modules/virtualisation/sysbox.nix
+++ b/nixos/modules/virtualisation/sysbox.nix
@@ -62,7 +62,10 @@ in
     security.unprivilegedUsernsClone = true;
 
     assertions = [
-      { assertion = !virtualisation.docker.enable or virtualisation.podman.enable;
+      { assertion = !virtualisation.docker.enable;
+        message = "Sysbox require docker to be functional";
+      }
+      { assertion = virtualisation.podman.enable;
         message = "Sysbox require docker to be functional";
       }
     ];
