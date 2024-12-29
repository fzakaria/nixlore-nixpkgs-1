From: "Sergei Zimmerman" <145775305+xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprnome: fix build
Date: Sun, 29 Dec 2024 21:32:15 +0000
Message-ID: <369239.patch.1f462cbb2651@nixpkgs.nixlore.dev>
In-Reply-To: <369239@nixpkgs.nixlore.dev>
References: <369239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369239/commits/1f462cbb265158cbe4724512d237a396fca5627e
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprnome/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/hy/hyprnome/package.nix b/pkgs/by-name/hy/hyprnome/package.nix
index 875acfba2ed2..0df623c839e2 100644
--- a/pkgs/by-name/hy/hyprnome/package.nix
+++ b/pkgs/by-name/hy/hyprnome/package.nix
@@ -19,6 +19,10 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-oxIZTp5ZJRUjXLpMw2nOnPHYHhHN03HWFRhBZ82Ac10=";
 
+  # Upstream has 'missing_docs = "deny"', which trips up test builds for 0.3.1 release.
+  # Let's just treat lints as warnings.
+  env.RUSTFLAGS = "--cap-lints warn";
+
   nativeBuildInputs = [ installShellFiles ];
 
   postInstall = ''
