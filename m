From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/64] nixos/ntopng: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 20:19:49 +0000
Message-ID: <343796.patch.fd82e6f85c1f@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796/commits/fd82e6f85c1f7564f16eb51c026c81c8325f9fa5
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ntopng.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/ntopng.nix b/nixos/modules/services/networking/ntopng.nix
index ebe9e3072e98..34944af64a1c 100644
--- a/nixos/modules/services/networking/ntopng.nix
+++ b/nixos/modules/services/networking/ntopng.nix
@@ -138,7 +138,11 @@ in
     # nice to have manual page and ntopng command in PATH
     environment.systemPackages = [ pkgs.ntopng ];
 
-    systemd.tmpfiles.rules = [ "d /var/lib/ntopng 0700 ntopng ntopng -" ];
+    systemd.tmpfiles.settings."10-ntopng"."/var/lib/ntopng".d = {
+      user = "ntopng";
+      group = "ntopng";
+      mode = "0700";
+    };
 
     systemd.services.ntopng = {
       description = "Ntopng Network Monitor";
