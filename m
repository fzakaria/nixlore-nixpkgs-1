From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] clboss: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:44:00 +0000
Message-ID: <601276.patch.362b3382802e@nixpkgs.nixlore.dev>
In-Reply-To: <601276@nixpkgs.nixlore.dev>
References: <601276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601276/commits/362b3382802e34ff04b3c2042f7d6d36efd94bbb
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clboss/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/cl/clboss/package.nix b/pkgs/by-name/cl/clboss/package.nix
index b746bf83d714..948567cfd779 100644
--- a/pkgs/by-name/cl/clboss/package.nix
+++ b/pkgs/by-name/cl/clboss/package.nix
@@ -21,16 +21,26 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-KAe9E1C68afnwKYyvPJubcKHNhJiIAqPH4/hQxk9Ugw=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoconf-archive
     autoreconfHook
     pkg-config
+  ];
+
+  buildInputs = [
     libev
     libunwind
     curlWithGnuTls
     sqlite
   ];
 
+  configureFlags = [
+    "CURL_CONFIG=${lib.getExe' (lib.getDev curlWithGnuTls) "curl-config"}"
+  ];
+
   enableParallelBuilding = true;
 
   meta = {
