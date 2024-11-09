From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-forecast: init at 0.1.0
Date: Sat, 09 Nov 2024 02:06:12 +0000
Message-ID: <354661.patch.f323f1ccfef7@nixpkgs.nixlore.dev>
In-Reply-To: <354661@nixpkgs.nixlore.dev>
References: <354661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354661/commits/f323f1ccfef75a7340750356de0baa30ed0bc77c
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-forecast/package.nix | 55 ++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/ni/nix-forecast/package.nix

diff --git a/pkgs/by-name/ni/nix-forecast/package.nix b/pkgs/by-name/ni/nix-forecast/package.nix
new file mode 100644
index 000000000000..1d0899a5f3f8
--- /dev/null
+++ b/pkgs/by-name/ni/nix-forecast/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  fetchFromGitHub,
+  installShellFiles,
+  makeBinaryWrapper,
+  nix,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "nix-forecast";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "getchoo";
+    repo = "nix-forecast";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-jfS7DXEIVHihC0/kH9W8ZJDOjoWuxdRvLMfzknElvrg=";
+  };
+
+  cargoHash = "sha256-EHqHdcMI1K7DqhmFfr0ipfAsyM7cP9/22bMs4uIV2To=";
+
+  nativeBuildInputs = [
+    installShellFiles
+    makeBinaryWrapper
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  # NOTE: Yes, we specifically need Nix. Lix does not have the newer
+  # `path-info --json` output used internally
+  postInstall = ''
+    wrapProgram $out/bin/nix-forecast --prefix PATH : ${lib.makeBinPath [ nix ]}
+
+    installShellCompletion --cmd nix-forecast \
+      --bash completions/nix-forecast.bash \
+      --fish completions/nix-forecast.fish \
+      --zsh completions/_nix-forecast
+  '';
+
+  env = {
+    COMPLETION_DIR = "completions";
+  };
+
+  meta = {
+    description = "Check the forecast for today's Nix builds";
+    homepage = "https://github.com/getchoo/nix-forecast";
+    changelog = "https://github.com/getchoo/nix-forecast/releases/tag/${version}";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ getchoo ];
+    mainProgram = "nix-forecast";
+  };
+}
