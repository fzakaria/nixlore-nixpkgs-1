From: "Jeremy Kescher" <jeremy@kescher.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd: Don't hardcode kbrequest.target
Date: Tue, 26 Mar 2024 19:03:42 +0000
Message-ID: <299279.patch.cdd979208177@nixpkgs.nixlore.dev>
In-Reply-To: <299279@nixpkgs.nixlore.dev>
References: <299279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299279/commits/cdd9792081770b2ff4075a705fbec4a870d3aa25
X-GitHub-Login: kescherCode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/systemd-lib.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
index c00b2d0f207c..dcdf70999058 100644
--- a/nixos/lib/systemd-lib.nix
+++ b/nixos/lib/systemd-lib.nix
@@ -279,7 +279,6 @@ in rec {
         # Stupid misc. symlinks.
         ln -s ${cfg.defaultUnit} $out/default.target
         ln -s ${cfg.ctrlAltDelUnit} $out/ctrl-alt-del.target
-        ln -s rescue.target $out/kbrequest.target
 
         mkdir -p $out/getty.target.wants/
         ln -s ../autovt@tty1.service $out/getty.target.wants/
