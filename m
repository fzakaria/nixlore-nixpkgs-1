From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/etc-overlay: fix chmod call in activation script
Date: Tue, 14 Jan 2025 11:44:33 +0000
Message-ID: <373712.patch.e5b0c411a434@nixpkgs.nixlore.dev>
In-Reply-To: <373712@nixpkgs.nixlore.dev>
References: <373712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373712/commits/e5b0c411a43459b42afb28a995d912b94841e777
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #373691
---
 nixos/modules/system/etc/etc.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/etc/etc.nix b/nixos/modules/system/etc/etc.nix
index 7c7db061359c..9e04467fd802 100644
--- a/nixos/modules/system/etc/etc.nix
+++ b/nixos/modules/system/etc/etc.nix
@@ -268,10 +268,10 @@ in
 
             ${lib.optionalString config.system.etc.overlay.mutable ''
               # These directories are usually created in initrd,
-              # but we need to create them here when we didn't we're called directly,
+              # but we need to create them here when we're called directly,
               # for instance by nixos-enter
               mkdir --parents /.rw-etc/upper /.rw-etc/work
-              chmod --recursive 0755 /.rw-etc
+              chmod 0755 /.rw-etc /.rw-etc/upper /.rw-etc/work
             ''}
 
             tmpMetadataMount=$(TMPDIR="/run" mktemp --directory -t nixos-etc-metadata.XXXXXXXXXX)
