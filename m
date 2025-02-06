From: "e2r2fx" <61915524+e2r2fx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] remove unnecessary copying of hosts's resolv.conf
Date: Thu, 06 Feb 2025 22:52:14 +0000
Message-ID: <379943.patch.be9c0e753b31@nixpkgs.nixlore.dev>
In-Reply-To: <379943@nixpkgs.nixlore.dev>
References: <379943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379943/commits/be9c0e753b31bc706397e4ae901fc5d8b8302502
X-GitHub-Login: e2r2fx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/expressvpn/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ex/expressvpn/package.nix b/pkgs/by-name/ex/expressvpn/package.nix
index d690ea470b9b..641edd36cb72 100644
--- a/pkgs/by-name/ex/expressvpn/package.nix
+++ b/pkgs/by-name/ex/expressvpn/package.nix
@@ -64,7 +64,6 @@ let
       mount -o remount,rw /host/etc/resolv.conf
       trap "umount /host/etc/resolv.conf" EXIT
 
-      cp /host/etc/resolv.conf /etc/resolv.conf;
       while inotifywait /etc 2>/dev/null;
       do
         cp /etc/resolv.conf /host/etc/resolv.conf;
