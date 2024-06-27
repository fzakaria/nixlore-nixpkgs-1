From: "0x61nas" <anas.elgarhy.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ducker: init at 0.0.3
Date: Thu, 27 Jun 2024 20:08:19 +0000
Message-ID: <323004.patch.d661c5146a1d@nixpkgs.nixlore.dev>
In-Reply-To: <323004@nixpkgs.nixlore.dev>
References: <323004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323004/commits/d661c5146a1d97e988d037d1c473f2f066c42963
X-GitHub-Login: 0x61nas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/ducker/package.nix | 31 ++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/du/ducker/package.nix

diff --git a/pkgs/by-name/du/ducker/package.nix b/pkgs/by-name/du/ducker/package.nix
new file mode 100644
index 000000000000..29a9ab742e1c
--- /dev/null
+++ b/pkgs/by-name/du/ducker/package.nix
@@ -0,0 +1,31 @@
+{ lib
+, fetchFromGitHub
+, rustPlatform
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "ducker";
+  version = "0.0.3";
+
+  src = fetchFromGitHub {
+    owner = "robertpsoane";
+    repo = "ducker";
+    rev = "v${version}";
+    hash = "sha256-rCzn+uv60LUB8H8reth6Mus3VBgBNPqLRgCWz+nXDDw=";
+  };
+
+  cargoHash = "sha256-qRnduB1ZH6sSumRhtlKIm8heflvbutS5Xy2ODhFrQRQ=";
+
+  # There is no tests
+  doCheck = false;
+
+  meta = {
+    description = "A terminal app for managing docker containers, inspired by K9s";
+    homepage = "https://github.com/robertpsoane/ducker";
+    changelog = "https://github.com/robertpsoane/ducker/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    mainProgram = "ducker";
+    maintainers = with lib.maintainers; [ anas ];
+    platforms = with lib.platforms; unix ++ windows;
+  };
+}
