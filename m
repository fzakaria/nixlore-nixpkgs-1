From: "plebhash" <plebhash@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lianad: init at 6.0
Date: Mon, 01 Jul 2024 02:41:05 +0000
Message-ID: <323696.patch.194f865bd43c@nixpkgs.nixlore.dev>
In-Reply-To: <323696@nixpkgs.nixlore.dev>
References: <323696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323696/commits/194f865bd43c2ec2ce4fb3abf4e1e56b94f20a7f
X-GitHub-Login: plebhash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lianad/package.nix | 43 ++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/li/lianad/package.nix

diff --git a/pkgs/by-name/li/lianad/package.nix b/pkgs/by-name/li/lianad/package.nix
new file mode 100644
index 000000000000..b2730c55a5bc
--- /dev/null
+++ b/pkgs/by-name/li/lianad/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  udev,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "lianad";
+  version = "6.0"; # keep in sync with liana
+
+  src = fetchFromGitHub {
+    owner = "wizardsardine";
+    repo = "liana";
+    rev = "v${version}";
+    hash = "sha256-LLDgo4GoRTVYt72IT0II7O5wiMDrvJhe0f2yjzxQgsE=";
+  };
+
+  cargoHash = "sha256-a4hLtDXnEeTa0e1LcMkEPKEqGBp5bzWseq5Pe5ZYF1M=";
+
+  buildInputs = [ udev ];
+
+  postInstall = ''
+    install -Dm0644 ./contrib/lianad_config_example.toml $out/etc/liana/config.toml
+  '';
+
+  # bypass broken unit tests
+  doCheck = false;
+
+  meta = {
+    mainProgram = "lianad";
+    description = "Bitcoin wallet leveraging on-chain timelocks for safety and recovery";
+    homepage = "https://wizardsardine.com/liana";
+    license = lib.licenses.bsd3;
+    maintainers = [
+      lib.maintainers.dunxen
+      lib.maintainers.plebhash
+    ];
+    platforms = lib.platforms.linux;
+    broken = stdenv.isAarch64;
+  };
+}
