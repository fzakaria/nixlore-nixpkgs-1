From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] renode-unstable: set pos for nixpkgs-update
Date: Fri, 11 Dec 2026 01:45:32 +0000
Message-ID: <600583.patch.fc4d36f2675d@nixpkgs.nixlore.dev>
In-Reply-To: <600583@nixpkgs.nixlore.dev>
References: <600583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600583/commits/fc4d36f2675df70501691f2b9bde19838883e23d
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

meta.position pointed to renode/package.nix, so nixpkgs-update edited
the wrong file and failed to find the old version.

Taken from #589986.

Co-authored-by: znaniye <134703788+znaniye@users.noreply.github.com>
Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/re/renode-unstable/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/re/renode-unstable/package.nix b/pkgs/by-name/re/renode-unstable/package.nix
index 9b3d33af4236..b5a61a9f2d52 100644
--- a/pkgs/by-name/re/renode-unstable/package.nix
+++ b/pkgs/by-name/re/renode-unstable/package.nix
@@ -13,6 +13,7 @@ renode.overrideAttrs (
   finalAttrs: old: {
     pname = "renode-unstable";
     version = "1.17.1-unstable-2026-12-11";
+    pos = __curPos;
 
     src = fetchFromGitHub {
       owner = "renode";
