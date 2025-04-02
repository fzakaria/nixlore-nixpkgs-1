From: "Leonie Marcy Vack" <dev@lgcl.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] znapzend: use system's zfs package
Date: Wed, 02 Apr 2025 13:14:10 +0000
Message-ID: <395479.patch.2e0d0d63333f@nixpkgs.nixlore.dev>
In-Reply-To: <395479@nixpkgs.nixlore.dev>
References: <395479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395479/commits/2e0d0d63333ffa8e768fdc69319b6a5da9d8f650
X-GitHub-Login: LogicalOverflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/znapzend.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/znapzend.nix b/nixos/modules/services/backup/znapzend.nix
index a49ff9fa5d66..4deb34e50ec5 100644
--- a/nixos/modules/services/backup/znapzend.nix
+++ b/nixos/modules/services/backup/znapzend.nix
@@ -474,7 +474,7 @@ in
         after = [ "zfs.target" ];
 
         path = with pkgs; [
-          zfs
+          config.boot.zfs.package
           mbuffer
           openssh
         ];
