From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] cockpit-machines: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 19:59:31 +0000
Message-ID: <600989.patch.6fcb6802c29e@nixpkgs.nixlore.dev>
In-Reply-To: <600989@nixpkgs.nixlore.dev>
References: <600989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600989/commits/6fcb6802c29e60ed8cc778a62317d376f97f0e84
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cockpit-machines/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cockpit-machines/package.nix b/pkgs/by-name/co/cockpit-machines/package.nix
index 1f9828f5629e..9a43a3e230e7 100644
--- a/pkgs/by-name/co/cockpit-machines/package.nix
+++ b/pkgs/by-name/co/cockpit-machines/package.nix
@@ -25,7 +25,10 @@ stdenv.mkDerivation (finalAttrs: {
     postFetch = "cp $out/node_modules/.package-lock.json $out/package-lock.json";
   };
 
-  buildInputs = [
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
     nodejs
     gettext
     (writeShellScriptBin "git" "true")
