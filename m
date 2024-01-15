From: "Krzysztof Nazarewski" <gpg@kdn.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/netclient: add missing wants
Date: Mon, 15 Jan 2024 14:39:33 +0000
Message-ID: <281151.patch.96a6eb85d511@nixpkgs.nixlore.dev>
In-Reply-To: <281151@nixpkgs.nixlore.dev>
References: <281151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281151/commits/96a6eb85d5113f9bb68c566c795e944fd6f8e5ee
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/netclient.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/netclient.nix b/nixos/modules/services/networking/netclient.nix
index b6eed3a6fbb0..26961b614a5e 100644
--- a/nixos/modules/services/networking/netclient.nix
+++ b/nixos/modules/services/networking/netclient.nix
@@ -15,6 +15,7 @@ in
     systemd.services.netclient = {
       wantedBy = [ "multi-user.target" ];
       after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
       description = "Netclient Daemon";
       serviceConfig = {
         Type = "simple";
