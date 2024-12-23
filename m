From: "js6pak" <me@6pak.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/gpu-screen-recorder: add the package to systemPackages and systemd.packages
Date: Mon, 23 Dec 2024 04:16:59 +0000
Message-ID: <367548.patch.1613c19b0853@nixpkgs.nixlore.dev>
In-Reply-To: <367548@nixpkgs.nixlore.dev>
References: <367548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367548/commits/1613c19b0853882adeaba062d543555ff761a380
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/gpu-screen-recorder.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/programs/gpu-screen-recorder.nix b/nixos/modules/programs/gpu-screen-recorder.nix
index 5a9401943dfe..07566f383091 100644
--- a/nixos/modules/programs/gpu-screen-recorder.nix
+++ b/nixos/modules/programs/gpu-screen-recorder.nix
@@ -28,6 +28,10 @@ in
   };
 
   config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ package ];
+
+    systemd.packages = [ package ];
+
     security.wrappers."gsr-kms-server" = {
       owner = "root";
       group = "root";
