From: "Zane Dufour" <zane@znd4.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tilt: add completions
Date: Thu, 16 Jan 2025 17:49:26 +0000
Message-ID: <374349.patch.6b04132c51af@nixpkgs.nixlore.dev>
In-Reply-To: <374349@nixpkgs.nixlore.dev>
References: <374349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374349/commits/6b04132c51af3dd6dd5d867265157c589bbbded9
X-GitHub-Login: znd4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tilt/binary.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/ti/tilt/binary.nix b/pkgs/by-name/ti/tilt/binary.nix
index 4c5e70520927..5035423def89 100644
--- a/pkgs/by-name/ti/tilt/binary.nix
+++ b/pkgs/by-name/ti/tilt/binary.nix
@@ -4,6 +4,8 @@
   src,
   version,
   tilt-assets,
+  stdenv,
+  installShellFiles,
 }:
 
 buildGoModule rec {
@@ -21,6 +23,15 @@ buildGoModule rec {
 
   ldflags = [ "-X main.version=${version}" ];
 
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd tilt \
+      --bash <($out/bin/tilt completion bash) \
+      --fish <($out/bin/tilt completion fish) \
+      --zsh <($out/bin/tilt completion zsh)
+  '';
+
   preBuild = ''
     mkdir -p pkg/assets/build
     cp -r ${tilt-assets}/* pkg/assets/build/
