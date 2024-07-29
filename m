From: "Deadbeef" <ent3rm4n@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dae: add service `after`
Date: Mon, 29 Jul 2024 16:46:04 +0000
Message-ID: <330896.patch.f8d5f7a9e197@nixpkgs.nixlore.dev>
In-Reply-To: <330896@nixpkgs.nixlore.dev>
References: <330896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330896/commits/f8d5f7a9e1973d7b2199a701874eb4ec90ed6b5d
X-GitHub-Login: fee1-dead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/dae.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/networking/dae.nix b/nixos/modules/services/networking/dae.nix
index 34ebb47c18e7..d97dcd64c899 100644
--- a/nixos/modules/services/networking/dae.nix
+++ b/nixos/modules/services/networking/dae.nix
@@ -129,6 +129,8 @@ in
             });
         in
         {
+          after = [ "network-online.target" "systemd-sysctl.service" ];
+          wants = [ "network-online.target" ];
           wantedBy = [ "multi-user.target" ];
           serviceConfig = {
             LoadCredential = [ "config.dae:${configPath}" ];
