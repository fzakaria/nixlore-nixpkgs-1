From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] cockpit-podman: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 19:59:32 +0000
Message-ID: <600989.patch.692ab4226237@nixpkgs.nixlore.dev>
In-Reply-To: <600989@nixpkgs.nixlore.dev>
References: <600989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600989/commits/692ab4226237e3964eba024dcaefe6f8dddf054f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cockpit-podman/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cockpit-podman/package.nix b/pkgs/by-name/co/cockpit-podman/package.nix
index 4782dc3e8cc7..4cdc508f9dba 100644
--- a/pkgs/by-name/co/cockpit-podman/package.nix
+++ b/pkgs/by-name/co/cockpit-podman/package.nix
@@ -24,7 +24,10 @@ stdenv.mkDerivation (finalAttrs: {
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
