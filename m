From: "Sergei Zimmerman" <145775305+xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] janus-gateway: fix build
Date: Sun, 20 Oct 2024 22:13:48 +0000
Message-ID: <350103.patch.2af5e7026e89@nixpkgs.nixlore.dev>
In-Reply-To: <350103@nixpkgs.nixlore.dev>
References: <350103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350103/commits/2af5e7026e896cd11c515062f8810e285c2587e5
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/janus-gateway/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/janus-gateway/default.nix b/pkgs/servers/janus-gateway/default.nix
index 9a0ecad23dd4..3d44258dd70f 100644
--- a/pkgs/servers/janus-gateway/default.nix
+++ b/pkgs/servers/janus-gateway/default.nix
@@ -44,6 +44,9 @@ stdenv.mkDerivation rec {
 
   makeFlags = [
     "BORINGSSL_LIBS=-L${lib.getLib boringssl}/lib"
+    # Linking with CXX because boringssl static libraries depend on C++ stdlib.
+    # Upstream issue: https://www.github.com/meetecho/janus-gateway/issues/3456
+    "CCLD=${stdenv.cc.targetPrefix}c++"
   ];
 
   outputs = [ "out" "dev" "doc" "man" ];
