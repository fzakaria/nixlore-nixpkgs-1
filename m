From: "David Morgan" <djm_uk@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wcurl: remove
Date: Fri, 04 Jul 2025 12:06:43 +0000
Message-ID: <422398.patch.8c5990e52474@nixpkgs.nixlore.dev>
In-Reply-To: <422398@nixpkgs.nixlore.dev>
References: <422398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422398/commits/8c5990e52474d00f30b2c98aaa6be534f9a97424
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wc/wcurl/package.nix | 81 -------------------------------
 pkgs/top-level/aliases.nix        |  1 +
 2 files changed, 1 insertion(+), 81 deletions(-)
 delete mode 100644 pkgs/by-name/wc/wcurl/package.nix

diff --git a/pkgs/by-name/wc/wcurl/package.nix b/pkgs/by-name/wc/wcurl/package.nix
deleted file mode 100644
index 630f2072f970..000000000000
--- a/pkgs/by-name/wc/wcurl/package.nix
+++ /dev/null
@@ -1,81 +0,0 @@
-{
-  stdenvNoCC,
-  lib,
-  coreutils,
-  curl,
-  fetchFromGitHub,
-  gnused,
-  installShellFiles,
-  nix-update-script,
-  makeBinaryWrapper,
-  shunit2,
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "wcurl";
-  version = "2025.05.26";
-
-  src = fetchFromGitHub {
-    owner = "curl";
-    repo = "wcurl";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-YeH+K+P+3iJ4v9et/B1PBi9nAr9L2xaYoMfSMP9ar9c=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    installShellFiles
-    makeBinaryWrapper
-  ];
-
-  nativeCheckInputs = [ shunit2 ];
-
-  doCheck = true;
-
-  dontBuild = true;
-
-  postPatch = ''
-    substituteInPlace wcurl \
-      --replace-fail '"curl "' '"${curl}/bin/curl "'
-  '';
-
-  checkPhase = ''
-    runHook preCheck
-
-    tests/tests.sh
-
-    runHook postCheck
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -D wcurl -t $out/bin
-    installManPage wcurl.1
-
-    runHook postInstall
-  '';
-
-  postFixup = ''
-    wrapProgram $out/bin/wcurl \
-      --inherit-argv0 \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          coreutils
-          gnused
-        ]
-      }
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    homepage = "https://curl.se/wcurl";
-    description = "Simple wrapper around curl to easily download files";
-    mainProgram = "wcurl";
-    license = lib.licenses.curl;
-    maintainers = with lib.maintainers; [ deejayem ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 0a6acc725d97..a5effe8e3284 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2100,6 +2100,7 @@ mapAliases {
     'wayfireApplications-unwrapped.wlroots' has been removed
   ''; # Add 2023-07-29
   waypoint = throw "waypoint has been removed from nixpkgs as the upstream project was archived"; # Added 2024-04-24
+  wcurl = throw "'wcurl' has been removed due to being bundled with 'curl'"; # Added 2025-07-04
   webkitgtk = throw "'webkitgtk' attribute has been removed from nixpkgs, use attribute with ABI version set explicitly"; # Added 2025-06-11
   webmetro = throw "'webmetro' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
   wg-bond = throw "'wg-bond' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
