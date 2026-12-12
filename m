From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] furtherance: install desktop entry
Date: Sat, 12 Dec 2026 17:28:26 +0000
Message-ID: <601434.patch.fd0b03f44b3b@nixpkgs.nixlore.dev>
In-Reply-To: <601434@nixpkgs.nixlore.dev>
References: <601434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601434/commits/fd0b03f44b3bc45b1faf882a10fdb3c893a27581
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install the upstream desktop entry and the SVG icon.

Assisted-by: Claude:claude-fable-5-2
---
 pkgs/by-name/fu/furtherance/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/fu/furtherance/package.nix b/pkgs/by-name/fu/furtherance/package.nix
index 82a4b4812493..5a6c23f0a1c8 100644
--- a/pkgs/by-name/fu/furtherance/package.nix
+++ b/pkgs/by-name/fu/furtherance/package.nix
@@ -50,6 +50,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=tests::timer_tests::timer_tests::test_split_task_input_basic"
   ];
 
+  postInstall = ''
+    install -Dm644 assets/linux/io.unobserved.furtherance.desktop -t $out/share/applications
+    install -Dm644 assets/icon/io.unobserved.furtherance.svg -t $out/share/icons/hicolor/scalable/apps
+  '';
+
   postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     patchelf $out/bin/${finalAttrs.meta.mainProgram} \
       --add-rpath ${
