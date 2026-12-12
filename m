From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] cockpit-podman: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 16:33:25 +0000
Message-ID: <601421.patch.692ab4226237@nixpkgs.nixlore.dev>
In-Reply-To: <601421@nixpkgs.nixlore.dev>
References: <601421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601421/commits/692ab4226237e3964eba024dcaefe6f8dddf054f
X-GitHub-Login: hatch01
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
