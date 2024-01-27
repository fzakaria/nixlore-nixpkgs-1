From: "Micah Tanner" <micahrocz777@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/navidrome: accept DataFolder option
Date: Sat, 27 Jan 2024 23:08:49 +0000
Message-ID: <284360.patch.f4867fb54f8a@nixpkgs.nixlore.dev>
In-Reply-To: <284360@nixpkgs.nixlore.dev>
References: <284360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284360/commits/f4867fb54f8ad6ed5e16a0a9603e0954c45111c4
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7d9e3e510b17eecd13922225c5e71d9b1fd92925)
---
 nixos/modules/services/audio/navidrome.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
index 77a0e74af9ca..0cff80241b36 100644
--- a/nixos/modules/services/audio/navidrome.nix
+++ b/nixos/modules/services/audio/navidrome.nix
@@ -53,6 +53,7 @@ in {
         RuntimeDirectory = "navidrome";
         RootDirectory = "/run/navidrome";
         ReadWritePaths = "";
+        BindPaths = lib.optional (cfg.settings ? DataFolder) cfg.settings.DataFolder;
         BindReadOnlyPaths = [
           # navidrome uses online services to download additional album metadata / covers
           "${config.environment.etc."ssl/certs/ca-certificates.crt".source}:/etc/ssl/certs/ca-certificates.crt"
