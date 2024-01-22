From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/33] nixos/kea: fix kea under network-online dep fix
Date: Mon, 22 Jan 2024 05:30:35 +0000
Message-ID: <282795.patch.4f5d54a8ef9c@nixpkgs.nixlore.dev>
In-Reply-To: <282795@nixpkgs.nixlore.dev>
References: <282795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282795/commits/4f5d54a8ef9c0885efd7f506a297125b8828a355
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/kea.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/kea.nix b/nixos/modules/services/networking/kea.nix
index 656ddd41fd12..f5c2753b6825 100644
--- a/nixos/modules/services/networking/kea.nix
+++ b/nixos/modules/services/networking/kea.nix
@@ -283,6 +283,7 @@ in
         "network-online.target"
         "time-sync.target"
       ];
+      wants = [ "network-online.target" ];
       wantedBy = [
         "kea-dhcp4-server.service"
         "kea-dhcp6-server.service"
