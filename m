From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mercurial: fix cross build
Date: Tue, 08 Apr 2025 08:09:10 +0000
Message-ID: <397033.patch.e60c532f69ca@nixpkgs.nixlore.dev>
In-Reply-To: <397033@nixpkgs.nixlore.dev>
References: <397033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397033/commits/e60c532f69ca99389eaa73b1a11c9a5722042e14
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mercurial/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/me/mercurial/package.nix b/pkgs/by-name/me/mercurial/package.nix
index bc60bd3fcb54..d9055acda551 100644
--- a/pkgs/by-name/me/mercurial/package.nix
+++ b/pkgs/by-name/me/mercurial/package.nix
@@ -45,6 +45,17 @@ let
       hash = "sha256-fqDoOeyDRSd90Z0HJQtEJhNNxdZoL/iAqGorCbTjjs0=";
     };
 
+    # fix cross-compile of Rust library
+    postPatch = lib.optionalString rustSupport ''
+      substituteInPlace setup.py \
+        --replace-fail "cargocmd = ['cargo', 'rustc', '--release']" \
+        "cargocmd = ['cargo', 'rustc', '--target', '${stdenv.hostPlatform.rust.rustcTarget}', '--release']" \
+        --replace-fail "rusttargetdir = os.path.join('rust', 'target', 'release')" \
+        "rusttargetdir = os.path.join('rust', 'target', '${stdenv.hostPlatform.rust.rustcTarget}', 'release')"
+      substituteInPlace Makefile \
+        --replace-fail 'rust/target/release' 'rust/target/${stdenv.hostPlatform.rust.rustcTarget}/release'
+    '';
+
     format = "other";
 
     passthru = { inherit python; }; # pass it so that the same version can be used in hg2git
