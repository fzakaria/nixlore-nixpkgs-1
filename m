From: =?utf-8?q?Dawid_Ci=C4=99=C5=BCarkiewicz?= <dpc@dpc.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/syncthing: make it easier to debug incorrect IDs
Date: Mon, 17 Mar 2025 19:55:48 +0000
Message-ID: <390742.patch.6df92865b111@nixpkgs.nixlore.dev>
In-Reply-To: <390742@nixpkgs.nixlore.dev>
References: <390742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390742/commits/6df92865b1119031947c82898e99a8297538a76d
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case of an incorrect ID, the behavior of this script
is quite tricky. See:

https://github.com/NixOS/nixpkgs/issues/326704#issuecomment-2730819822

for more info.
---
 nixos/modules/services/networking/syncthing.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
index 91aa7f59cf96..fdf38ac75539 100644
--- a/nixos/modules/services/networking/syncthing.nix
+++ b/nixos/modules/services/networking/syncthing.nix
@@ -121,6 +121,7 @@ let
           '[.[].${s.GET_IdAttrName}] - $new_ids | .[]'
         )"
         for id in ''${stale_${conf_type}_ids}; do
+          >&2 echo "Deleting stale device: $id"
           curl -X DELETE ${s.baseAddress}/$id
         done
       ''
