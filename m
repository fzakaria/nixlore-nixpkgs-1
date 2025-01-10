From: "Nikita Tikhonov" <nekitdevofficial@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] changelogging: init at 0.7.0
Date: Fri, 10 Jan 2025 13:20:23 +0000
Message-ID: <372645.patch.3ad21240eb23@nixpkgs.nixlore.dev>
In-Reply-To: <372645@nixpkgs.nixlore.dev>
References: <372645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372645/commits/3ad21240eb23b6b87e2f809dd2d32874b588dc32
X-GitHub-Login: nekitdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/changelogging/package.nix | 36 +++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ch/changelogging/package.nix

diff --git a/pkgs/by-name/ch/changelogging/package.nix b/pkgs/by-name/ch/changelogging/package.nix
new file mode 100644
index 000000000000..5610d401744b
--- /dev/null
+++ b/pkgs/by-name/ch/changelogging/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  fetchCrate,
+  rustPlatform,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "changelogging";
+  version = "0.7.0";
+
+  src = fetchCrate {
+    inherit pname version;
+    hash = "sha256-orTUCBHacD0MQNfhOUWdh9RxT/9YNvgfCHFDr2eNQic=";
+  };
+
+  cargoHash = "sha256-2uYNwKjD0vX+C2Sj2epyTqe4sMqPa7cwVwoUHs3vtQE=";
+
+  useFetchCargoVendor = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "CLI tool for building changelogs from fragments";
+    homepage = "https://github.com/nekitdev/changelogging";
+    changelog = "https://github.com/nekitdev/changelogging/releases/tag/v${version}";
+    platforms = lib.platforms.all;
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.nekitdev ];
+    mainProgram = "changelogging";
+  };
+}
