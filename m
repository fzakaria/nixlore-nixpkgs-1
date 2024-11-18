From: "Collin Diekvoss" <Collin@Diekvoss.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nh_plus: init at 3.6.0-0
Date: Mon, 18 Nov 2024 22:52:19 +0000
Message-ID: <357106.patch.94142d368b17@nixpkgs.nixlore.dev>
In-Reply-To: <357106@nixpkgs.nixlore.dev>
References: <357106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357106/commits/94142d368b179ba8ad9f0d50bb0694b7400d426d
X-GitHub-Login: ToyVo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix     |  6 +++
 pkgs/by-name/nh/nh_plus/package.nix | 65 +++++++++++++++++++++++++++++
 2 files changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/nh/nh_plus/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 79dab21bad9e..2f65b3b66a9d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -22396,6 +22396,12 @@
     githubId = 90456;
     name = "Rebecca (Bex) Kelly";
   };
+  ToyVo = {
+    name = "Collin Diekvoss";
+    email = "Collin@Diekvoss.com";
+    github = "ToyVo";
+    githubId = 5168912;
+  };
   tpw_rules = {
     name = "Thomas Watson";
     email = "twatson52@icloud.com";
diff --git a/pkgs/by-name/nh/nh_plus/package.nix b/pkgs/by-name/nh/nh_plus/package.nix
new file mode 100644
index 000000000000..aac000d42316
--- /dev/null
+++ b/pkgs/by-name/nh/nh_plus/package.nix
@@ -0,0 +1,65 @@
+{
+  stdenv,
+  lib,
+  rustPlatform,
+  installShellFiles,
+  makeBinaryWrapper,
+  darwin,
+  fetchFromGitHub,
+  nix-update-script,
+  nvd,
+  nix-output-monitor,
+}:
+let
+  version = "3.6.0-0";
+  runtimeDeps = [
+    nvd
+    nix-output-monitor
+  ];
+in
+rustPlatform.buildRustPackage {
+  inherit version;
+  pname = "nh_plus";
+
+  src = fetchFromGitHub {
+    owner = "ToyVo";
+    repo = "nh_plus";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-u6rTrvXRii4wm1qs1F0/IcRDLwfEcEDxC5YO5NkL8Gg=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    installShellFiles
+    makeBinaryWrapper
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    darwin.apple_sdk.frameworks.SystemConfiguration
+  ];
+
+  preFixup = ''
+    installShellCompletion --cmd nh \
+      --bash <("$out/bin/nh" completions --shell bash) \
+      --zsh <("$out/bin/nh" completions --shell zsh) \
+      --fish <("$out/bin/nh" completions --shell fish)
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/nh \
+      --prefix PATH : ${lib.makeBinPath runtimeDeps}
+  '';
+
+  cargoHash = "sha256-U6ff8spNpAp50QcLVQzIB9zUOGkBbd5E5S4eFD5Cdgk=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Fork of nh with added support for nix-darwin and other features.";
+    homepage = "https://github.com/ToyVo/nh_plus";
+    license = lib.licenses.eupl12;
+    mainProgram = "nh";
+    maintainers = with lib.maintainers; [ ToyVo ];
+  };
+}
