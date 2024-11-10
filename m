From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ad: init at 0.1.3
Date: Sun, 10 Nov 2024 15:27:56 +0000
Message-ID: <355006.patch.6a695ba78641@nixpkgs.nixlore.dev>
In-Reply-To: <355006@nixpkgs.nixlore.dev>
References: <355006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355006/commits/6a695ba7864143c4cf79e0980bd445d760728a3e
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/ad/package.nix | 61 ++++++++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/ad/ad/package.nix

diff --git a/pkgs/by-name/ad/ad/package.nix b/pkgs/by-name/ad/ad/package.nix
new file mode 100644
index 000000000000..2fdf571d1d11
--- /dev/null
+++ b/pkgs/by-name/ad/ad/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "ad";
+  version = "0.1.3";
+
+  src = fetchFromGitHub {
+    owner = "sminez";
+    repo = "ad";
+    rev = "refs/tags/${version}";
+    hash = "sha256-l1SyrJW3lZIvoFZG57Bj134sUcoq60xfeXjzVaZPfzs=";
+  };
+
+  cargoHash = "sha256-wpR9wZA5SGyLI1ScfZwSENuUMI/iX3YS0P/o9drIwoo=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  checkFlags = [
+    # both assume `/usr/bin/sh` exists
+    "--skip=buffer::tests::try_expand_known_works::file_that_exists_abs_path"
+    "--skip=buffer::tests::try_expand_known_works::file_that_exists_abs_path_with_addr"
+  ];
+
+  postInstall = ''
+    installManPage doc/man/ad.1
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  doInstallCheck = true;
+
+  meta = {
+    description = "Adaptable text editor";
+    longDescription = ''
+      ad (pronounced A.D.) is an attempt at combining a modal
+      editing interface of likes of vi and kakoune with the
+      approach to extensibility of Plan9's Acme. Inside
+      of ad text is something you can execute as well as edit.
+
+      It is primarily intended as playground for experimenting
+      with implementing various text editor features and
+      currently is not at all optimised or feature complete
+      enough for use as your main text editor.
+    '';
+    homepage = "https://github.com/sminez/ad";
+    license = lib.licenses.mit;
+    mainProgram = "ad";
+    maintainers = with lib.maintainers; [ aleksana ];
+    # rely on unix domain socket
+    # https://github.com/sminez/ad/issues/28
+    platforms = lib.platforms.unix;
+  };
+}
