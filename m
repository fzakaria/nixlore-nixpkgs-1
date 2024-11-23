From: "Shawn8901" <shawn8901@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] programs/nh: allow flake uris to be set
Date: Sat, 23 Nov 2024 15:02:32 +0000
Message-ID: <358462.patch.2f0c1ca85559@nixpkgs.nixlore.dev>
In-Reply-To: <358462@nixpkgs.nixlore.dev>
References: <358462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358462/commits/2f0c1ca8555930611c47473184a3726d5ee0c1c9
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/nh.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/nh.nix b/nixos/modules/programs/nh.nix
index c42fb2fc724a..e67975499851 100644
--- a/nixos/modules/programs/nh.nix
+++ b/nixos/modules/programs/nh.nix
@@ -15,10 +15,11 @@ in
     package = lib.mkPackageOption pkgs "nh" { };
 
     flake = lib.mkOption {
-      type = lib.types.nullOr lib.types.path;
+      type = lib.types.nullOr lib.types.str;
       default = null;
       description = ''
-        The path that will be used for the `FLAKE` environment variable.
+        Any type of flake refereneces like `github:user/nixos-config` or a path like `/home/user/nixos-config`.
+        The input will be used for the `FLAKE` environment variable.
 
         `FLAKE` is used by nh as the default flake for performing actions, like `nh os switch`.
       '';
