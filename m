From: "Noud Jaspers" <noud@collateral.energy>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] codex: fix build by adding openssl.dev to buildInputs
Date: Mon, 07 Jul 2025 12:46:22 +0000
Message-ID: <423191.patch.5304f33a5aab@nixpkgs.nixlore.dev>
In-Reply-To: <423191@nixpkgs.nixlore.dev>
References: <423191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423191/commits/5304f33a5aab47b86ecefaf59d8a6b751bfd87fb
X-GitHub-Login: noudjuhhh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codex/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
index 4fe1a05cf5c2..c9e4a59a0ca3 100644
--- a/pkgs/by-name/co/codex/package.nix
+++ b/pkgs/by-name/co/codex/package.nix
@@ -27,6 +27,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pkg-config
     openssl
   ];
+  buildInputs = [
+    openssl.dev
+  ];
 
   checkFlags = [
     "--skip=keeps_previous_response_id_between_tasks" # Requires network access
