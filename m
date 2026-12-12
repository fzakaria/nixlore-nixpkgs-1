From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] incron: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 10:58:26 +0000
Message-ID: <601243.patch.3d7c65f96b08@nixpkgs.nixlore.dev>
In-Reply-To: <601243@nixpkgs.nixlore.dev>
References: <601243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601243/commits/3d7c65f96b08bad53e0ec1a83f42ad8240e276ec
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/incron/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/in/incron/package.nix b/pkgs/by-name/in/incron/package.nix
index 954612529c24..aa272d1498ad 100644
--- a/pkgs/by-name/in/incron/package.nix
+++ b/pkgs/by-name/in/incron/package.nix
@@ -16,6 +16,9 @@ stdenv.mkDerivation rec {
     sha256 = "11d5f98cjafiv9h9zzzrw2s06s2fvdg8gp64km7mdprd2xmy6dih";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   patches = [ ./default_path.patch ];
 
   prePatch = ''
