From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] cockpit-files: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 19:59:30 +0000
Message-ID: <600989.patch.6f71e5c864f4@nixpkgs.nixlore.dev>
In-Reply-To: <600989@nixpkgs.nixlore.dev>
References: <600989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600989/commits/6f71e5c864f484a9c5338806284f76d6b1018ca4
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cockpit-files/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cockpit-files/package.nix b/pkgs/by-name/co/cockpit-files/package.nix
index 28d7c880af81..9f8631f7aa64 100644
--- a/pkgs/by-name/co/cockpit-files/package.nix
+++ b/pkgs/by-name/co/cockpit-files/package.nix
@@ -23,7 +23,10 @@ stdenv.mkDerivation (finalAttrs: {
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
