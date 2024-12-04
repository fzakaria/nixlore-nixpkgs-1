From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] forgejo.updateScript: fix the regex escape
Date: Wed, 04 Dec 2024 20:52:10 +0000
Message-ID: <361871.patch.6db3c2f63358@nixpkgs.nixlore.dev>
In-Reply-To: <361871@nixpkgs.nixlore.dev>
References: <361871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361871/commits/6db3c2f63358afbecb4ebe839b20538b8dc79f73
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/forgejo/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fo/forgejo/generic.nix b/pkgs/by-name/fo/forgejo/generic.nix
index 798546554376..18bc5790cb4b 100644
--- a/pkgs/by-name/fo/forgejo/generic.nix
+++ b/pkgs/by-name/fo/forgejo/generic.nix
@@ -153,7 +153,7 @@ buildGoModule rec {
     updateScript = nix-update-script {
       extraArgs = nixUpdateExtraArgs ++ [
         "--version-regex"
-        "v(${lib.versions.major version}\.[0-9.]+)"
+        "v(${lib.versions.major version}\\.[0-9.]+)"
       ];
     };
   };
