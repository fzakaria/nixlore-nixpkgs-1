From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaml-language-server: fix strictDeps
Date: Sun, 23 Feb 2025 07:13:58 +0000
Message-ID: <384443.patch.cf5c72e745a7@nixpkgs.nixlore.dev>
In-Reply-To: <384443@nixpkgs.nixlore.dev>
References: <384443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384443/commits/cf5c72e745a71f0332a010e930dad79d90fefef6
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yaml-language-server/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ya/yaml-language-server/package.nix b/pkgs/by-name/ya/yaml-language-server/package.nix
index 34f05c5deeef..5004a4b6f130 100644
--- a/pkgs/by-name/ya/yaml-language-server/package.nix
+++ b/pkgs/by-name/ya/yaml-language-server/package.nix
@@ -31,6 +31,10 @@ stdenv.mkDerivation rec {
     yarn
     nodejs
   ];
+
+  # NodeJS is also needed here so that script interpreter get patched
+  buildInputs = [ nodejs ];
+
   strictDeps = true;
 
   configurePhase = ''
