From: "Andrew Kvalheim" <andrew@kvalhe.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rrsync: correct meta.mainProgram
Date: Sun, 27 Oct 2024 17:58:16 +0000
Message-ID: <351720.patch.1dd51262377c@nixpkgs.nixlore.dev>
In-Reply-To: <351720@nixpkgs.nixlore.dev>
References: <351720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351720/commits/1dd51262377c991e88067dc4d15f7572e64ffb02
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rrsync.meta inherits from rsync.meta, so #248417 had the effect of
setting rrsync.meta.mainProgram to "rsync", which doesn’t exist:

    /nix/store/…-rrsync-3.3.0/bin/rsync: No such file or directory

Re #298509
---
 pkgs/applications/networking/sync/rsync/rrsync.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/sync/rsync/rrsync.nix b/pkgs/applications/networking/sync/rsync/rrsync.nix
index 67cec6eeeeaf..7bbdbf3adc1e 100644
--- a/pkgs/applications/networking/sync/rsync/rrsync.nix
+++ b/pkgs/applications/networking/sync/rsync/rrsync.nix
@@ -27,5 +27,6 @@ stdenv.mkDerivation {
 
   meta = rsync.meta // {
     description = "Helper to run rsync-only environments from ssh-logins";
+    mainProgram = "rrsync";
   };
 }
