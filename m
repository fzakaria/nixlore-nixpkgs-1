From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] snx-rs: install desktop entry
Date: Sat, 12 Dec 2026 17:28:32 +0000
Message-ID: <601434.patch.b42f3b2ad5d8@nixpkgs.nixlore.dev>
In-Reply-To: <601434@nixpkgs.nixlore.dev>
References: <601434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601434/commits/b42f3b2ad5d82f560e78fbc927a487ab557d9fc3
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install the upstream desktop entry of `snx-rs-gui`. Replace `/usr/bin/snx-rs-gui` with `snx-rs-gui` in `Exec`, `TryExec` and the actions.

Assisted-by: Claude:claude-fable-5-2
---
 pkgs/by-name/sn/snx-rs/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sn/snx-rs/package.nix b/pkgs/by-name/sn/snx-rs/package.nix
index 4da282c3c059..4d1bb2bb4949 100644
--- a/pkgs/by-name/sn/snx-rs/package.nix
+++ b/pkgs/by-name/sn/snx-rs/package.nix
@@ -45,6 +45,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=platform::linux::tests::test_xfrm_check"
   ];
 
+  postInstall = ''
+    install -Dm644 package/snx-rs-gui.desktop -t $out/share/applications
+    substituteInPlace $out/share/applications/snx-rs-gui.desktop \
+      --replace-fail "/usr/bin/snx-rs-gui" "snx-rs-gui"
+  '';
+
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
