From: "octodi" <127038896+octodi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] Update nixos/modules/programs/nist-feed.nix
Date: Mon, 29 Jan 2024 17:54:29 +0000
Message-ID: <284812.patch.1bf4758bb2ec@nixpkgs.nixlore.dev>
In-Reply-To: <284812@nixpkgs.nixlore.dev>
References: <284812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284812/commits/1bf4758bb2ec010dea94a9f5b5bca7d7c317831c
X-GitHub-Login: octodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: h7x4 <h7x4@nani.wtf>
---
 nixos/modules/programs/nist-feed.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/programs/nist-feed.nix b/nixos/modules/programs/nist-feed.nix
index 3b2265bd3eb6..28de9bc9995c 100644
--- a/nixos/modules/programs/nist-feed.nix
+++ b/nixos/modules/programs/nist-feed.nix
@@ -33,7 +33,6 @@ in
     systemd.user.services.nist-feed = {
         wantedBy = [ "default.target" ];
         description = "A notification daemon for CVEs";
-        path = [ pkgs.curl pkgs.busybox ];
         serviceConfig = {
           Type = "oneshot";
           ExecStart = "${cfg.package}/bin/nist-feed ${cfg.extraArgs}";
