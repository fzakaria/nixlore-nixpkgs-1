From: "Bazyli Cyran" <bazyli@cyran.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] git-chain: init at 0-unstable-2024-09-09
Date: Wed, 18 Sep 2024 17:39:31 +0000
Message-ID: <342850.patch.d7bc62a1c4e8@nixpkgs.nixlore.dev>
In-Reply-To: <342850@nixpkgs.nixlore.dev>
References: <342850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342850/commits/d7bc62a1c4e85c1e4f4c2649a38ba21859d3fb54
X-GitHub-Login: bcyran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-chain/package.nix | 48 +++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/gi/git-chain/package.nix

diff --git a/pkgs/by-name/gi/git-chain/package.nix b/pkgs/by-name/gi/git-chain/package.nix
new file mode 100644
index 000000000000..1b66e4eb5d21
--- /dev/null
+++ b/pkgs/by-name/gi/git-chain/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  openssl,
+  git,
+  nix-update-script,
+  stdenv,
+  darwin,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "git-chain";
+  version = "0-unstable-2024-08-09";
+
+  src = fetchFromGitHub {
+    owner = "dashed";
+    repo = "git-chain";
+    rev = "4fee033ea1ee51bbb6b7f75411f0f4f799aea1e2";
+    hash = "sha256-wQZXixg7mCBUo18z/WCkTWW3R0j2jxs8t1yaQzY3Eu4=";
+  };
+
+  cargoHash = "sha256-pRxOrlDgfSpUBY2WKfoIH9ngLzb2noiLqxA3/6s+mRw=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs =
+    [ openssl ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin (
+      with darwin.apple_sdk.frameworks;
+      [
+        Security
+      ]
+    );
+
+  nativeCheckInputs = [ git ];
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = with lib; {
+    description = "Tool for rebasing a chain of local git branches";
+    homepage = "https://github.com/dashed/git-chain";
+    license = licenses.mit;
+    mainProgram = "git-chain";
+    maintainers = with maintainers; [ bcyran ];
+  };
+}
