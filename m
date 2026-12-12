From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] scrub: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:02:17 +0000
Message-ID: <601295.patch.91e8e5a14192@nixpkgs.nixlore.dev>
In-Reply-To: <601295@nixpkgs.nixlore.dev>
References: <601295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601295/commits/91e8e5a141927c9b991180eea7d252502391d52c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scrub/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/scrub/package.nix b/pkgs/by-name/sc/scrub/package.nix
index 24c9341999bc..663d0a7434b7 100644
--- a/pkgs/by-name/sc/scrub/package.nix
+++ b/pkgs/by-name/sc/scrub/package.nix
@@ -18,11 +18,13 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "0ndcri2ddzqlsxvy1b607ajyd4dxpiagzx331yyi7hf3ijph129f";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
   nativeBuildInputs = [
     autoconf
     automake
+    libtool
   ];
-  buildInputs = [ libtool ];
 
   preConfigure = "./autogen.sh";
 
