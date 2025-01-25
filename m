From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fornalder: remove
Date: Sat, 25 Jan 2025 10:58:45 +0000
Message-ID: <376656.patch.8eb32e4f7340@nixpkgs.nixlore.dev>
In-Reply-To: <376656@nixpkgs.nixlore.dev>
References: <376656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376656/commits/8eb32e4f73403a2f4f7e8a0997b9c0cc2bf8d19f
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3 years since the last upstream commit.
---
 pkgs/by-name/fo/fornalder/package.nix | 39 ---------------------------
 pkgs/top-level/aliases.nix            |  1 +
 2 files changed, 1 insertion(+), 39 deletions(-)
 delete mode 100644 pkgs/by-name/fo/fornalder/package.nix

diff --git a/pkgs/by-name/fo/fornalder/package.nix b/pkgs/by-name/fo/fornalder/package.nix
deleted file mode 100644
index 84b88da240fe..000000000000
--- a/pkgs/by-name/fo/fornalder/package.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  makeWrapper,
-  gnuplot,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "fornalder";
-  version = "unstable-2022-12-25";
-
-  src = fetchFromGitHub {
-    owner = "hpjansson";
-    repo = pname;
-    rev = "3248128fe320d88183d17a65e936092e07d6529b";
-    sha256 = "sha256-IPSxVWJs4EhyBdA1NXpD8v3fusewt1ELpn/kbZt7c5Q=";
-  };
-
-  cargoHash = "sha256-eK+oQbOQj8pKiOTXzIgRjzVB7Js8MMa9V6cF9D98Ftc=";
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  postInstall = ''
-    wrapProgram $out/bin/fornalder \
-      --suffix PATH : ${lib.makeBinPath [ gnuplot ]}
-  '';
-
-  meta = with lib; {
-    description = "Visualize long-term trends in collections of Git repositories";
-    homepage = "https://github.com/hpjansson/fornalder";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [
-      astro
-      figsoda
-    ];
-    mainProgram = "fornalder";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index af905e1b5a9c..1008d04e1971 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -409,6 +409,7 @@ mapAliases {
   fmt_8 = throw "fmt_8 has been removed as it is obsolete and was no longer used in the tree"; # Added 2024-11-12
   foldingathome = throw "'foldingathome' has been renamed to/replaced by 'fahclient'"; # Converted to throw 2024-10-17
   forgejo-actions-runner = forgejo-runner; # Added 2024-04-04
+  fornalder = throw "'fornalder' has been removed as it is unmaintained upstream"; # Added 2025-01-25
   foundationdb71 = throw "foundationdb71 has been removed; please upgrade to foundationdb73"; # Added 2024-12-28
 
   fractal-next = fractal; # added 2023-11-25
