From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libselinux: use final attrs instead of rec
Date: Fri, 04 Apr 2025 19:19:52 +0000
Message-ID: <396105.patch.6a68eb9a0def@nixpkgs.nixlore.dev>
In-Reply-To: <396105@nixpkgs.nixlore.dev>
References: <396105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396105/commits/6a68eb9a0def9f5b6d21ae3b63a411eceed758da
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libselinux/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libselinux/package.nix b/pkgs/by-name/li/libselinux/package.nix
index e317f2a4e14a..06dcc41a88c5 100644
--- a/pkgs/by-name/li/libselinux/package.nix
+++ b/pkgs/by-name/li/libselinux/package.nix
@@ -16,7 +16,8 @@
 assert enablePython -> swig != null && python3 != null;
 
 stdenv.mkDerivation (
-  rec {
+  finalAttrs:
+  {
     pname = "libselinux";
     version = "3.8.1";
     inherit (libsepol) se_url;
@@ -29,7 +30,7 @@ stdenv.mkDerivation (
     ] ++ lib.optional enablePython "py";
 
     src = fetchurl {
-      url = "${se_url}/${version}/libselinux-${version}.tar.gz";
+      url = "${finalAttrs.se_url}/${finalAttrs.version}/libselinux-${finalAttrs.version}.tar.gz";
       hash = "sha256-7C0nifkxFS0hwdsetLwgLOTszt402b6eNg47RSQ87iw=";
     };
 
