From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] synchrony: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 09:05:17 +0000
Message-ID: <601204.patch.a4cbb02918ea@nixpkgs.nixlore.dev>
In-Reply-To: <601204@nixpkgs.nixlore.dev>
References: <601204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601204/commits/a4cbb02918ea18fdc70d04b1907f421a73ffcd68
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/synchrony/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sy/synchrony/package.nix b/pkgs/by-name/sy/synchrony/package.nix
index ff92f3cda5f7..c6fd43e2b3e6 100644
--- a/pkgs/by-name/sy/synchrony/package.nix
+++ b/pkgs/by-name/sy/synchrony/package.nix
@@ -21,12 +21,18 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-D+XibmfMd3jZUEnHqStOuvcrEhDvodey0GXQ57RvJ38=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     nodejs
     pnpmConfigHook
     pnpm_11
   ];
 
+  # Shebang of cli.js
+  buildInputs = [ nodejs ];
+
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_11;
