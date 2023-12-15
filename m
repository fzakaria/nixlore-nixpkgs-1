From: "Stephen Andary" <stephen@jamminmusic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] use electron_25 - failing - error: function 'anonymous lambda' called with unexpected argument 'electron'
Date: Fri, 15 Dec 2023 14:44:50 +0000
Message-ID: <274476.patch.786d27541c24@nixpkgs.nixlore.dev>
In-Reply-To: <274476@nixpkgs.nixlore.dev>
References: <274476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274476/commits/786d27541c24bcd49a22a20684599a7cb1973fc9
X-GitHub-Login: andar1an
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/etcher/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/etcher/default.nix b/pkgs/tools/misc/etcher/default.nix
index 1bafbffa9aac..57560007a7e2 100644
--- a/pkgs/tools/misc/etcher/default.nix
+++ b/pkgs/tools/misc/etcher/default.nix
@@ -8,11 +8,12 @@
   dpkg,
   makeWrapper,
   udev,
-  electron,
+  electron_25,
 }:
 stdenv.mkDerivation rec {
   pname = "etcher";
   version = "1.18.13";
+  electron = electron_25;
 
   src = fetchurl {
     url = "https://github.com/balena-io/etcher/releases/download/v${version}/balena-etcher_${version}_amd64.deb";
