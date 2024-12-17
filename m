From: "Marvin Vogt" <m@rvinvogt.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hanko: init at 0.5.2 https://github.com/SRv6d/hanko/blob/main/CHANGELOG.md
Date: Tue, 17 Dec 2024 21:40:50 +0000
Message-ID: <366005.patch.792b24aafeae@nixpkgs.nixlore.dev>
In-Reply-To: <366005@nixpkgs.nixlore.dev>
References: <366005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366005/commits/792b24aafeaefd7e6be6513da95ee4bc93f30a9a
X-GitHub-Login: marvinvogt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply suggestions from code review

Co-authored-by: Leah Amelia Chen <github@acc.pluie.me>

Remove `with lib`
---
 pkgs/by-name/ha/hanko/package.nix | 38 +++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ha/hanko/package.nix

diff --git a/pkgs/by-name/ha/hanko/package.nix b/pkgs/by-name/ha/hanko/package.nix
new file mode 100644
index 000000000000..4b9eff1b10dc
--- /dev/null
+++ b/pkgs/by-name/ha/hanko/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  fetchFromGitHub,
+  installShellFiles,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "hanko";
+  version = "0.5.2";
+
+  src = fetchFromGitHub {
+    owner = "SRv6d";
+    repo = "hanko";
+    tag = "v${version}";
+    hash = "sha256-gytnUta/sNa8vJMvVS/DMwRc4R/8rmOnEfBKEjRpfGs=";
+  };
+  cargoHash = "sha256-rlKFS1ppUoyZ1X2PeG8tEB44Ysqi7kCLqR+ECVIdPjs=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installManPage assets/manpages/*.1
+
+    installShellCompletion assets/completions/hanko.bash
+    installShellCompletion assets/completions/_hanko
+    installShellCompletion assets/completions/hanko.fish
+  '';
+
+  meta = {
+    description = "Keeps your Git allowed signers file up to date";
+    homepage = "https://github.com/SRv6d/hanko";
+    changelog = "https://github.com/SRv6d/hanko/blob/main/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ srv6d ];
+    mainProgram = "hanko";
+  };
+}
