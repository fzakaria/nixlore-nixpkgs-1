From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] kanidm: lower rust requrement to 1.77
Date: Thu, 22 Aug 2024 12:16:16 +0000
Message-ID: <336528.patch.96c742c78f5a@nixpkgs.nixlore.dev>
In-Reply-To: <336528@nixpkgs.nixlore.dev>
References: <336528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336528/commits/96c742c78f5a2a47d72252eeb5634a093e7c2ab8
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kanidm/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ka/kanidm/package.nix b/pkgs/by-name/ka/kanidm/package.nix
index 1f845756304f..405fbfffd781 100644
--- a/pkgs/by-name/ka/kanidm/package.nix
+++ b/pkgs/by-name/ka/kanidm/package.nix
@@ -50,6 +50,8 @@ rustPlatform.buildRustPackage rec {
       substituteInPlace libs/profiles/${KANIDM_BUILD_PROFILE}.toml \
         --replace '@htmx_ui_pkg_path@' "${placeholder "out"}/ui/hpkg" \
         --replace '@web_ui_pkg_path@' "${placeholder "out"}/ui/pkg"
+
+        substituteInPlace Cargo.toml --replace-fail 'rust-version = "1.79"' 'rust-version = "1.77"'
     '';
 
   nativeBuildInputs = [
