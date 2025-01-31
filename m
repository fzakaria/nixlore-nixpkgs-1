From: "lyranico" <lyranico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nfd: format
Date: Fri, 31 Jan 2025 16:16:48 +0000
Message-ID: <378308.patch.103e437aae9c@nixpkgs.nixlore.dev>
In-Reply-To: <378308@nixpkgs.nixlore.dev>
References: <378308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378308/commits/103e437aae9ca15691ba94226db0759b2dc864f2
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nf/nfd/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/nf/nfd/package.nix b/pkgs/by-name/nf/nfd/package.nix
index 203969852617..9b43e82ce16b 100644
--- a/pkgs/by-name/nf/nfd/package.nix
+++ b/pkgs/by-name/nf/nfd/package.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "named-data";
     repo = "NFD";
-    rev = "NFD-${version}";
+    tag = "NFD-${version}";
     hash = "sha256-HbKPO3gwQWOZf4QZE+N7tAiqsNl1GrcwE4EUGjWmf5s=";
   };
 
@@ -35,6 +35,7 @@ stdenv.mkDerivation rec {
     sphinx
     wafHook
   ];
+
   buildInputs =
     [
       libpcap
@@ -43,16 +44,17 @@ stdenv.mkDerivation rec {
     ]
     ++ lib.optional withWebSocket websocketpp
     ++ lib.optional withSystemd systemd;
+
   wafConfigureFlags = [
     "--boost-includes=${boost.dev}/include"
     "--boost-libs=${boost.out}/lib"
   ] ++ lib.optional (!withWebSocket) "--without-websocket";
 
-  meta = with lib; {
+  meta = {
     homepage = "https://named-data.net/";
     description = "Named Data Networking (NDN) Forwarding Daemon";
-    license = licenses.gpl3Plus;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ bertof ];
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ bertof ];
   };
 }
