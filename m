From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libpostal: fix build with GCC14
Date: Tue, 21 Jan 2025 07:47:23 +0000
Message-ID: <375451.patch.ba509e583a9c@nixpkgs.nixlore.dev>
In-Reply-To: <375451@nixpkgs.nixlore.dev>
References: <375451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375451/commits/ba509e583a9c3d77d54fe8c430de37e11f045d5a
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpostal/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libpostal/package.nix b/pkgs/by-name/li/libpostal/package.nix
index 74b0402e04f9..1ea99af6c997 100644
--- a/pkgs/by-name/li/libpostal/package.nix
+++ b/pkgs/by-name/li/libpostal/package.nix
@@ -34,6 +34,10 @@ in stdenv.mkDerivation rec {
     "--disable-data-download"
   ] ++ lib.optionals stdenv.hostPlatform.isAarch64 [ "--disable-sse2" ];
 
+  env = {
+    NIX_CFLAGS_COMPILE = "-Wno-incompatible-pointer-types";
+  };
+
   postBuild = lib.optionalString withData ''
     mkdir -p $out/share/libpostal
     ln -s ${assets-language-classifier}/language_classifier $out/share/libpostal/language_classifier
