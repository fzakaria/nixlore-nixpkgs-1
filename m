From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongosh: tweak for autoupdate
Date: Thu, 16 Jan 2025 03:23:52 +0000
Message-ID: <374209.patch.1591eee008d1@nixpkgs.nixlore.dev>
In-Reply-To: <374209@nixpkgs.nixlore.dev>
References: <374209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374209/commits/1591eee008d18d84bc338ee4043e64e3ced33389
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mongosh/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/mongosh/package.nix b/pkgs/by-name/mo/mongosh/package.nix
index 52248dc8e86e..5a5833fd282f 100644
--- a/pkgs/by-name/mo/mongosh/package.nix
+++ b/pkgs/by-name/mo/mongosh/package.nix
@@ -11,7 +11,7 @@ let
 in
 buildNpmPackage {
   pname = "mongosh";
-  inherit (source) version;
+  version = source.version;
 
   src = fetchurl {
     url = "https://registry.npmjs.org/mongosh/-/${source.filename}";
