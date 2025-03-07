From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kandim: improve updateScript regex
Date: Fri, 07 Mar 2025 03:58:14 +0000
Message-ID: <387794.patch.110e84f585da@nixpkgs.nixlore.dev>
In-Reply-To: <387794@nixpkgs.nixlore.dev>
References: <387794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387794/commits/110e84f585da3aa82ad8fdc28eedcc097d0b7c0e
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kanidm/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ka/kanidm/generic.nix b/pkgs/by-name/ka/kanidm/generic.nix
index ddaaba190fff..9b9a95df57c3 100644
--- a/pkgs/by-name/ka/kanidm/generic.nix
+++ b/pkgs/by-name/ka/kanidm/generic.nix
@@ -144,7 +144,7 @@ rustPlatform.buildRustPackage rec {
       # avoid spurious releases and tags such as "debs"
       extraArgs = [
         "-vr"
-        "v(.*)"
+        "v([0-9\\.]*)"
         "--override-filename"
         "pkgs/by-name/ka/kanidm/${
           builtins.replaceStrings [ "." ] [ "_" ] (lib.versions.majorMinor kanidm.version)
