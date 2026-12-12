From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] libnvidia-container: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:04:30 +0000
Message-ID: <601249.patch.d41ffe6a9fe5@nixpkgs.nixlore.dev>
In-Reply-To: <601249@nixpkgs.nixlore.dev>
References: <601249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601249/commits/d41ffe6a9fe5e6fae8b18fcc9c966a53fb75ea17
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnvidia-container/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libnvidia-container/package.nix b/pkgs/by-name/li/libnvidia-container/package.nix
index d7af07574237..1c5b786be344 100644
--- a/pkgs/by-name/li/libnvidia-container/package.nix
+++ b/pkgs/by-name/li/libnvidia-container/package.nix
@@ -127,6 +127,9 @@ stdenv.mkDerivation (finalAttrs: {
     ];
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     pkg-config
     go
