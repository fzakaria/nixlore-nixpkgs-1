From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] nixos/wivrn: add firewalld files
Date: Mon, 14 Apr 2025 15:03:27 +0000
Message-ID: <398587.patch.14105a5e862d@nixpkgs.nixlore.dev>
In-Reply-To: <398587@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587/commits/14105a5e862d238522c17b14752e484edd61ea87
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/video/wivrn.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/video/wivrn.nix b/nixos/modules/services/video/wivrn.nix
index 9c7250fb7d08..5508a51137c3 100644
--- a/nixos/modules/services/video/wivrn.nix
+++ b/nixos/modules/services/video/wivrn.nix
@@ -231,6 +231,8 @@ in
       allowedUDPPorts = [ 9757 ];
     };
 
+    services.firewalld.packages = [ cfg.package ];
+
     environment = {
       systemPackages = [
         cfg.package
