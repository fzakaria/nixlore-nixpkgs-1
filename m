From: "TheRealGramdalf" <79593869+TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dashy-ui: fix uncalled settings override phase (#360933)
Date: Mon, 02 Dec 2024 22:07:20 +0000
Message-ID: <361234.patch.03a1d1f093a1@nixpkgs.nixlore.dev>
In-Reply-To: <361234@nixpkgs.nixlore.dev>
References: <361234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361234/commits/03a1d1f093a17c4db1b811ead8c3929dc9a1b201
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 415ef7a355794f38951a0baeb104b9b145f3ca67)
---
 pkgs/by-name/da/dashy-ui/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/da/dashy-ui/package.nix b/pkgs/by-name/da/dashy-ui/package.nix
index dafb76a7c8ef..d7245ad19b33 100644
--- a/pkgs/by-name/da/dashy-ui/package.nix
+++ b/pkgs/by-name/da/dashy-ui/package.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
   # the way the client parses things
   # - Instead, we use `yq-go` to convert it to yaml
   # Config validation needs to happen after yarnConfigHook, since it's what sets the yarn offline cache
-  postYarnConfigHook = lib.optional (settings != { }) ''
+  preBuild = lib.optional (settings != { }) ''
     echo "Writing settings override..."
     yq --output-format yml '${builtins.toFile "conf.json" ''${builtins.toJSON settings}''}' > user-data/conf.yml
     yarn validate-config --offline
