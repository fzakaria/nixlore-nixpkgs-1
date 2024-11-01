From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] forgejo: remove `refs/tags/` from github release `meta.changelog`
Date: Fri, 01 Nov 2024 22:01:30 +0000
Message-ID: <353000.patch.69d3ba44662f@nixpkgs.nixlore.dev>
In-Reply-To: <353000@nixpkgs.nixlore.dev>
References: <353000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353000/commits/69d3ba44662fab5bc6fd0d81b8fabe6c23013854
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/forgejo/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fo/forgejo/generic.nix b/pkgs/by-name/fo/forgejo/generic.nix
index daef0e418e49..756843b7d2af 100644
--- a/pkgs/by-name/fo/forgejo/generic.nix
+++ b/pkgs/by-name/fo/forgejo/generic.nix
@@ -155,7 +155,7 @@ buildGoModule rec {
   meta = {
     description = "Self-hosted lightweight software forge";
     homepage = "https://forgejo.org";
-    changelog = "https://codeberg.org/forgejo/forgejo/releases/tag/${src.rev}";
+    changelog = "https://codeberg.org/forgejo/forgejo/releases/tag/v${version}";
     license = if lib.versionAtLeast version "9.0.0" then lib.licenses.gpl3Plus else lib.licenses.mit;
     maintainers = with lib.maintainers; [ emilylange urandom bendlas adamcstephens marie ];
     broken = stdenv.hostPlatform.isDarwin;
