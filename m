From: "Nabeen Tiwaree" <nabeen0x01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/by-name/is/is-fast/package.nix
Date: Fri, 07 Mar 2025 19:44:44 +0000
Message-ID: <388004.patch.897cfc19fb04@nixpkgs.nixlore.dev>
In-Reply-To: <388004@nixpkgs.nixlore.dev>
References: <388004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388004/commits/897cfc19fb049aac721b94934375f5f270b0338a
X-GitHub-Login: pwnwriter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Gaétan Lepage <33058747+GaetanLepage@users.noreply.github.com>
---
 pkgs/by-name/is/is-fast/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/is/is-fast/package.nix b/pkgs/by-name/is/is-fast/package.nix
index 0b9f8ad566a8..7472fa527beb 100644
--- a/pkgs/by-name/is/is-fast/package.nix
+++ b/pkgs/by-name/is/is-fast/package.nix
@@ -36,6 +36,12 @@ rustPlatform.buildRustPackage rec {
     RUSTONIG_SYSTEM_LIBONIG = true;
   };
 
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+  # Error creating config directory: Operation not permitted (os error 1)
+  # Using writableTmpDirAsHomeHomeHook is not working
+    "--skip=generate_config::tests::test_run_creates_config_file"
+  ];
+
   passthru = {
     updateScript = nix-update-script { };
   };
