From: "Sergei Zimmerman" <145775305+xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] timidity: fix cross
Date: Thu, 19 Dec 2024 20:31:47 +0000
Message-ID: <366626.patch.d3cea41fbe8b@nixpkgs.nixlore.dev>
In-Reply-To: <366626@nixpkgs.nixlore.dev>
References: <366626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366626/commits/d3cea41fbe8bd0ad32e42a38c31e075c0a94fa14
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been broken at some point (seemingly in 7e5cc4d3ce9721fb3de0cd4535e17d43b06f9b53).
Substituting pkg-config -> $PKG_CONFIG in configure script seems a bit better than
resorting to unconditional NIX_LDFLAGS. Since autoreconfHook can't be used we can't patch configure.ac.
---
 pkgs/tools/misc/timidity/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/misc/timidity/default.nix b/pkgs/tools/misc/timidity/default.nix
index 85917ccf2d86..a624efc23759 100644
--- a/pkgs/tools/misc/timidity/default.nix
+++ b/pkgs/tools/misc/timidity/default.nix
@@ -32,6 +32,11 @@ stdenv.mkDerivation rec {
     ./configure-compat.patch
   ];
 
+  postPatch = ''
+    substituteInPlace configure \
+      --replace-fail "\$(pkg-config" "\$(\$PKG_CONFIG"
+  '';
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs =
     [
