From: "Julio Tain Sueiras" <juliosueiras@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] Updated with security switch
Date: Sun, 10 Dec 2023 01:07:36 +0000
Message-ID: <273241.patch.ea0591b3f999@nixpkgs.nixlore.dev>
In-Reply-To: <273241@nixpkgs.nixlore.dev>
References: <273241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273241/commits/ea0591b3f999ebf9bc3a86b75d1399f3388c60d4
X-GitHub-Login: juliosueiras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/sysbox.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/virtualisation/sysbox.nix b/nixos/modules/virtualisation/sysbox.nix
index e95d4da4b116..62dfc787d3b2 100644
--- a/nixos/modules/virtualisation/sysbox.nix
+++ b/nixos/modules/virtualisation/sysbox.nix
@@ -60,6 +60,8 @@ in
 
       virtualisation.docker.extraOptions = pkgs.lib.mkForce ''--add-runtime=sysbox=${cfg.package}/bin/sysbox-runc'';
 
+      security.unprivilegedUsernsClone = true;
+
       assertions = [
         { assertion = !virtualisation.docker.enable or virtualisation.podman.enable;
           message = "Sysbox require docker to be functional";
