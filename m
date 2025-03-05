From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] todesk: bind tmpfs on /opt/todesk
Date: Wed, 05 Mar 2025 11:38:48 +0000
Message-ID: <387275.patch.933137e052b2@nixpkgs.nixlore.dev>
In-Reply-To: <387275@nixpkgs.nixlore.dev>
References: <387275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387275/commits/933137e052b2cd9cd8bc7004580a698cc805477f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4a565d6b1fa930b69b8a4a79f036dfd1e6493726)
---
 pkgs/by-name/to/todesk/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/to/todesk/package.nix b/pkgs/by-name/to/todesk/package.nix
index 24f9ec992a41..3e1e0a0806d5 100644
--- a/pkgs/by-name/to/todesk/package.nix
+++ b/pkgs/by-name/to/todesk/package.nix
@@ -41,12 +41,8 @@ let
     pname = "todesk-unwrapped";
     version = version;
     src = fetchurl {
-      url = "https://newdl.todesk.com/linux/todesk-v${finalAttrs.version}-amd64.deb";
+      url = "https://web.archive.org/web/20250302114501if_/https://newdl.todesk.com/linux/todesk-v4.7.2.0-amd64.deb";
       hash = "sha256-v7VpXXFVaKI99RpzUWfAc6eE7NHGJeFrNeUTbVuX+yg=";
-      curlOptsList = [
-        "--user-agent"
-        "Mozilla/5.0"
-      ];
     };
     nativeBuildInputs = [ dpkg ];
 
@@ -108,6 +104,7 @@ buildFHSEnv {
     libva
   ];
   extraBwrapArgs = [
+    "--tmpfs /opt/todesk"
     "--bind /var/lib/todesk /opt/todesk/config" # create the folder before bind to avoid permission denided.
     "--bind ${todesk-unwrapped}/bin /opt/todesk/bin"
     "--bind /var/lib/todesk /etc/todesk" # service write uuid here. Such a pain!
