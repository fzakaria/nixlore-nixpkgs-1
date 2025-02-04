From: "Levizor" <levizorri@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] clock-tui: init at 0.5.0
Date: Tue, 04 Feb 2025 00:51:11 +0000
Message-ID: <379216.patch.1529ce7c5c4d@nixpkgs.nixlore.dev>
In-Reply-To: <379216@nixpkgs.nixlore.dev>
References: <379216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379216/commits/1529ce7c5c4d0735c69e47d2bfe3342beabbe137
X-GitHub-Login: Levizor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clock-tui/package.nix | 46 +++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/cl/clock-tui/package.nix

diff --git a/pkgs/by-name/cl/clock-tui/package.nix b/pkgs/by-name/cl/clock-tui/package.nix
new file mode 100644
index 000000000000..fa9034321077
--- /dev/null
+++ b/pkgs/by-name/cl/clock-tui/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "clock-tui";
+  version = "0.5.0";
+  src = fetchFromGitHub {
+    owner = "race604";
+    repo = "clock-tui";
+    tag = "v${version}";
+    hash = "sha256-sXfGm36WgL6h06cT9TowkaEaBB1roe4qP3OW2JJ3EwQ=";
+  };
+
+  useFetchCargoVendor = true;
+
+  cargoHash = "sha256-JbuHwc8sGnwypp+8TTMgT47thZ9+KNhfMBirErxEpW8=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    $out/bin/xtask
+    rm -f $out/bin/xtask
+
+    installManPage assets/gen/tclock.1
+
+    installShellCompletion --cmd tclock \
+      --bash <(cat assets/gen/tclock.bash) \
+      --fish <(cat assets/gen/tclock.fish) \
+      --zsh <(cat assets/gen/_tclock)
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Clock app in terminal written in Rust, supports local clock, timer and stopwatch";
+    homepage = "https://github.com/race604/clock-tui";
+    license = lib.licenses.mit;
+    mainProgram = "tclock";
+    maintainers = with lib.maintainers; [ Levizor ];
+  };
+}
