From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] powertop: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:30:00 +0000
Message-ID: <601014.patch.1c6cc3b60d23@nixpkgs.nixlore.dev>
In-Reply-To: <601014@nixpkgs.nixlore.dev>
References: <601014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601014/commits/1c6cc3b60d238f32b769ca48408d29825b2211c7
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/powertop/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/po/powertop/package.nix b/pkgs/by-name/po/powertop/package.nix
index 845aced08ab7..e17cca7f6b9a 100644
--- a/pkgs/by-name/po/powertop/package.nix
+++ b/pkgs/by-name/po/powertop/package.nix
@@ -35,10 +35,14 @@ stdenv.mkDerivation (finalAttrs: {
     "man"
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     meson
     ninja
     pkg-config
+    gettext # msgfmt
   ];
 
   buildInputs = [
