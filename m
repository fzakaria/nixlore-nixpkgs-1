From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] castget: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 00:19:02 +0000
Message-ID: <601097.patch.076094876bba@nixpkgs.nixlore.dev>
In-Reply-To: <601097@nixpkgs.nixlore.dev>
References: <601097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601097/commits/076094876bba2dbb0d9d18df16c769fedb738079
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/castget/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ca/castget/package.nix b/pkgs/by-name/ca/castget/package.nix
index ea63f33a8c38..ef4ecba8a489 100644
--- a/pkgs/by-name/ca/castget/package.nix
+++ b/pkgs/by-name/ca/castget/package.nix
@@ -44,6 +44,10 @@ stdenv.mkDerivation (finalAttrs: {
     libxml2
     taglib
   ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoreconfHook
     # See comment on locale above
@@ -51,6 +55,8 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
 
+  configureFlags = [ "CURL_CONFIG=${lib.getExe' (lib.getDev curl) "curl-config"}" ];
+
   meta = {
     description = "Simple, command-line based RSS enclosure downloader";
     mainProgram = "castget";
