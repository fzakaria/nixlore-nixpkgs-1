From: "Nils" <mail@nils.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rs-git-fsmonitor: 0.1.3 (deleted) -> 0.2.0
Date: Mon, 03 Feb 2025 16:47:32 +0000
Message-ID: <379131.patch.733b91ed5b96@nixpkgs.nixlore.dev>
In-Reply-To: <379131@nixpkgs.nixlore.dev>
References: <379131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379131/commits/733b91ed5b9696d72efc30078f8f930228fb3be3
X-GitHub-Login: nilscc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* enable useFetchCargoVendor by providing correct hashes
* Add myself as maintainer
* use lib explicitely
---
 pkgs/by-name/rs/rs-git-fsmonitor/package.nix | 36 ++++++++++++++++++++
 pkgs/top-level/aliases.nix                   |  1 -
 2 files changed, 36 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/rs/rs-git-fsmonitor/package.nix

diff --git a/pkgs/by-name/rs/rs-git-fsmonitor/package.nix b/pkgs/by-name/rs/rs-git-fsmonitor/package.nix
new file mode 100644
index 000000000000..095c3c4e80f1
--- /dev/null
+++ b/pkgs/by-name/rs/rs-git-fsmonitor/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  makeWrapper,
+  watchman,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "rs-git-fsmonitor";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "jgavris";
+    repo = "rs-git-fsmonitor";
+    tag = "v${version}";
+    hash = "sha256-+5nR+/09HmFk3mq2B8NTeBT50aBG85yXEdeO6BhStVw=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-WkqJSbtaJxaagJMsdFiVozi1SkrfxXyM9bdZeimwJag=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postFixup = ''
+    wrapProgram $out/bin/rs-git-fsmonitor --prefix PATH ":" "${lib.makeBinPath [ watchman ]}"
+  '';
+
+  meta = {
+    description = "Fast git core.fsmonitor hook written in Rust";
+    homepage = "https://github.com/jgavris/rs-git-fsmonitor";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nilscc ];
+    mainProgram = "rs-git-fsmonitor";
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 403a59eaad18..21dfb35be8af 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1227,7 +1227,6 @@ mapAliases {
   rnix-hashes = throw "'rnix-hashes' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
   rpiboot-unstable = throw "'rpiboot-unstable' has been renamed to/replaced by 'rpiboot'"; # Converted to throw 2024-10-17
   rr-unstable = rr; # Added 2022-09-17
-  rs-git-fsmonitor = throw "'rs-git-fsmonitor' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
   rtx = mise; # Added 2024-01-05
   runCommandNoCC = runCommand;
   runCommandNoCCLocal = runCommandLocal;
