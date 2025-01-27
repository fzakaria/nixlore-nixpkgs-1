From: "Charles Hall" <charles@computer.surgery>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] serious-sans: drop
Date: Mon, 27 Jan 2025 06:13:35 +0000
Message-ID: <377216.patch.f6d24e9f4803@nixpkgs.nixlore.dev>
In-Reply-To: <377216@nixpkgs.nixlore.dev>
References: <377216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377216/commits/f6d24e9f4803e6fcd0e7a85d54a00518e65bfd2c
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2505.section.md   |  2 ++
 pkgs/by-name/se/serious-sans/package.nix      | 34 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 3 insertions(+), 34 deletions(-)
 delete mode 100644 pkgs/by-name/se/serious-sans/package.nix

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 4b888f502d00..912714512726 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -229,6 +229,8 @@
 
 - `poac` has been renamed to `cabinpkg` to match the upstream name change but an alias has been added. See the [new name announcement](https://github.com/orgs/cabinpkg/discussions/1052) for more details.
 
+- `serious-sans` has been removed because upstream changed its name to Serious Shanns, which is not currently packaged.
+
 - `racket_7_9` has been removed, as it is insecure. It is recommended to use Racket 8 instead.
 
 - `services.mongodb.initialRootPassword` has been replaced with the more secure option [`services.mongodb.initialRootPasswordFile`](#opt-services.mongodb.initialRootPasswordFile)
diff --git a/pkgs/by-name/se/serious-sans/package.nix b/pkgs/by-name/se/serious-sans/package.nix
deleted file mode 100644
index 64159fc2d482..000000000000
--- a/pkgs/by-name/se/serious-sans/package.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  stdenvNoCC,
-  lib,
-  fetchFromGitHub,
-}:
-
-stdenvNoCC.mkDerivation {
-  pname = "serious-sans";
-  version = "unstable-2023-09-04";
-
-  src = fetchFromGitHub {
-    owner = "kaBeech";
-    repo = "serious-sans";
-    rev = "a23f2b303fa3b1ec8788c5abba67b44ca5a3cc0a";
-    hash = "sha256-sPb9ZVDTBaZHT0Q/I9OfP7BMYJXPBiKkebzKgUHNuZM=";
-  };
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/fonts/serious-sans
-    cp SeriousSans/*/* $out/share/fonts/serious-sans
-
-    runHook postInstall
-  '';
-
-  meta = {
-    homepage = "https://github.com/kaBeech/serious-sans";
-    description = "Legible monospace font for playful professionals";
-    license = with lib.licenses; [ mit ];
-    maintainers = with lib.maintainers; [ CobaltCause ];
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c206664e0356..d8ddd54aa6c3 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1246,6 +1246,7 @@ mapAliases {
   semeru-jre-bin-16 = throw "Semeru 16 has been removed as it has reached its end of life"; # Added 2024-08-01
   sensu = throw "sensu has been removed as the upstream project is deprecated. Consider using `sensu-go`"; # Added 2024-10-28
   serial-unit-testing = throw "'serial-unit-testing' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
+  serious-sans = throw "'serious-sans' has been renamed to 'serious-shanns', which is not currently packaged"; # Added 2025-01-26
   session-desktop-appimage = session-desktop;
   sequoia = sequoia-sq; # Added 2023-06-26
   sexp = sexpp; # Added 2023-07-03
