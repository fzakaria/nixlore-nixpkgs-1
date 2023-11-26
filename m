From: "Patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tox-prpl: drop
Date: Sun, 26 Nov 2023 10:41:20 +0000
Message-ID: <270105.patch.8becfc1c0ee1@nixpkgs.nixlore.dev>
In-Reply-To: <270105@nixpkgs.nixlore.dev>
References: <270105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270105/commits/8becfc1c0ee165a92a3735ae2dae1592c7d2e561
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pidgin-plugins/tox-prpl/default.nix       | 28 -------------------
 1 file changed, 28 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/tox-prpl/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/tox-prpl/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/tox-prpl/default.nix
deleted file mode 100644
index eb606f796cfb..000000000000
--- a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/tox-prpl/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, libtoxcore, pidgin, autoreconfHook, libsodium }:
-
-stdenv.mkDerivation rec {
-  pname = "tox-prpl";
-  version = "0.5.1";
-
-  src = fetchFromGitHub {
-    owner  = "jin-eld";
-    repo   = "tox-prpl";
-    rev    = "v${version}";
-    sha256 = "0ms367l2f7x83k407c93bmhpyc820f1css61fh2gx4jq13cxqq3p";
-  };
-
-  NIX_LDFLAGS = "-lssp -lsodium";
-
-  postInstall = "mv $out/lib/purple-2 $out/lib/pidgin";
-
-  buildInputs = [ libtoxcore pidgin libsodium ];
-  nativeBuildInputs = [ autoreconfHook ];
-
-  meta = with lib; {
-    broken = true; # unmaintained and not compatible with current Tox API.
-    homepage = "https://github.com/jin-eld/tox-prpl";
-    description = "Tox plugin for Pidgin / libpurple";
-    license = licenses.gpl3;
-    platforms = platforms.linux;
-  };
-}
