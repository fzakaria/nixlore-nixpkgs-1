From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] docker: 27.3.1 -> 27.4.0
Date: Fri, 04 Apr 2025 15:14:17 +0000
Message-ID: <396059.patch.b6150d02cd61@nixpkgs.nixlore.dev>
In-Reply-To: <396059@nixpkgs.nixlore.dev>
References: <396059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396059/commits/b6150d02cd61d0688198bcf28d5ee8c0ea82b2be
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: teutat3s <10206665+teutat3s@users.noreply.github.com>

(manually cherry picked from commit 8befa299345079229504fb9a707ef583844dd71a)
---
 .../virtualization/docker/default.nix           | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index da6883a4ac70..b68b86b3b46e 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -32,6 +32,7 @@ rec {
       runc,
       tini,
       libtool,
+      bash,
       sqlite,
       iproute2,
       docker-buildx,
@@ -82,6 +83,10 @@ rec {
           hash = runcHash;
         };
 
+        preBuild = ''
+          substituteInPlace Makefile --replace-warn "/bin/bash" "${lib.getExe bash}"
+        '';
+
         # docker/runc already include these patches / are not applicable
         patches = [ ];
       };
@@ -433,15 +438,15 @@ rec {
   };
 
   docker_27 = callPackage dockerGen rec {
-    version = "27.3.1";
+    version = "27.4.0";
     cliRev = "v${version}";
-    cliHash = "sha256-Iurud1BwswGZCFgJ04/wl1U9AKcsXDmzFXLFCrjfc0Y=";
+    cliHash = "sha256-q6xKERB5K7idExTrwFfX2ORs2G/55s2pybyhPcV5wuo=";
     mobyRev = "v${version}";
     mobyHash = "sha256-AKl06k2ePWOFhL3oH086HcLLYs2Da+wLOcGjGnQ0SXE=";
-    runcRev = "v1.1.14";
-    runcHash = "sha256-7PYbSZqCQLTaeFppuNz5mxDlwEyLkA5zpdMhWy1tWmc=";
-    containerdRev = "v1.7.22";
-    containerdHash = "sha256-8IHBKai4PvvTuHPDTgx9wFEBzz4MM7Mwo8Q/bzFRzfk=";
+    runcRev = "v1.2.2";
+    runcHash = "sha256-hRi7TJP73hRd/v8hisEUx9P2I2J5oF0Wv60NWHORI7Y=";
+    containerdRev = "v1.7.24";
+    containerdHash = "sha256-03vJs61AnTuFAdImZjBfn1izFcoalVJdVs9DZeDcABI=";
     tiniRev = "v0.19.0";
     tiniHash = "sha256-ZDKu/8yE5G0RYFJdhgmCdN3obJNyRWv6K/Gd17zc1sI=";
   };
