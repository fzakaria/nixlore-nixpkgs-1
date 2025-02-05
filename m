From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] strip-ansi: init at 0.1.0-unstable-2024-09-01
Date: Wed, 05 Feb 2025 19:48:22 +0000
Message-ID: <379684.patch.d11070b3f69f@nixpkgs.nixlore.dev>
In-Reply-To: <379684@nixpkgs.nixlore.dev>
References: <379684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379684/commits/d11070b3f69ff353c80dc123db4e5516f551cabf
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/strip-ansi/package.nix | 46 ++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/st/strip-ansi/package.nix

diff --git a/pkgs/by-name/st/strip-ansi/package.nix b/pkgs/by-name/st/strip-ansi/package.nix
new file mode 100644
index 000000000000..466046295c80
--- /dev/null
+++ b/pkgs/by-name/st/strip-ansi/package.nix
@@ -0,0 +1,46 @@
+{
+  stdenv,
+  buildPackages,
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  nix-update-script,
+  installShellFiles,
+}:
+let
+  canRunStripAnsi = stdenv.hostPlatform.emulatorAvailable buildPackages;
+  stripAnsiCompletions = "${stdenv.hostPlatform.emulator buildPackages} $out/bin/strip-ansi-completions";
+in
+rustPlatform.buildRustPackage {
+  pname = "strip-ansi";
+  version = "0.1.0-unstable-2024-09-01";
+
+  src = fetchFromGitHub {
+    owner = "KSXGitHub";
+    repo = "strip-ansi-cli";
+    rev = "60dbdbc22b41f743c237cb75b11e72cf7884b792";
+    hash = "sha256-FvozEjNWXE1XEIq/06JehES7LVKoWmzIoaB4fD1kUsY=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-kebx9OrAeh4c01VDUmlfTVn0EgFfzewiXjaQ3qtJrPY=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString canRunStripAnsi ''
+    installShellCompletion --cmd strip-ansi \
+      --bash <(${stripAnsiCompletions} bash) \
+      --fish <(${stripAnsiCompletions} fish) \
+      --zsh <(${stripAnsiCompletions} zsh)
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/KSXGitHub/strip-ansi-cli";
+    description = "Strip ANSI escape sequences from text";
+    license = [ lib.licenses.mit ];
+    maintainers = [ lib.maintainers._9999years ];
+    mainProgram = "strip-ansi";
+  };
+}
