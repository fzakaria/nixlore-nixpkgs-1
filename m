From: "Michal Sojka" <michal.sojka@cvut.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] daemontools: don't use deprecated substituteInPlace --replace
Date: Sat, 28 Dec 2024 22:23:11 +0000
Message-ID: <368939.patch.91be9cf29d07@nixpkgs.nixlore.dev>
In-Reply-To: <368939@nixpkgs.nixlore.dev>
References: <368939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368939/commits/91be9cf29d07df8a363ac4442386f94609fee1ba
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/daemontools/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/da/daemontools/package.nix b/pkgs/by-name/da/daemontools/package.nix
index 996ec6f904b2..e137079280e7 100644
--- a/pkgs/by-name/da/daemontools/package.nix
+++ b/pkgs/by-name/da/daemontools/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
     sed -i -e '1 s_$_ -include ${glibc.dev}/include/errno.h_' src/conf-cc
 
     substituteInPlace src/Makefile \
-      --replace '/bin/sh' '${bash}/bin/bash -oxtrace'
+      --replace-fail '/bin/sh' '${bash}/bin/bash -oxtrace'
 
     sed -i -e "s_^PATH=.*_PATH=$src/daemontools-${version}/compile:''${PATH}_" src/rts.tests
 
