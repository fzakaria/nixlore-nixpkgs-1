From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] screenly-cli: init at 0.2.3
Date: Tue, 28 Nov 2023 15:53:59 +0000
Message-ID: <270678.patch.9c4dd01dea63@nixpkgs.nixlore.dev>
In-Reply-To: <270678@nixpkgs.nixlore.dev>
References: <270678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270678/commits/9c4dd01dea631e494d46885a0a8f64bd7bbbbefc
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/screenly-cli/package.nix | 57 ++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/sc/screenly-cli/package.nix

diff --git a/pkgs/by-name/sc/screenly-cli/package.nix b/pkgs/by-name/sc/screenly-cli/package.nix
new file mode 100644
index 000000000000..4113e3c57f4c
--- /dev/null
+++ b/pkgs/by-name/sc/screenly-cli/package.nix
@@ -0,0 +1,57 @@
+{ darwin
+, fetchpatch
+, fetchFromGitHub
+, lib
+, perl
+, pkg-config
+, openssl
+, rustPlatform
+, stdenv
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "screenly-cli";
+  version = "0.2.3";
+
+  src = fetchFromGitHub {
+    owner = "screenly";
+    repo = "cli";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-rQK1EYb1xYtcxq0Oj4eY9PCFMoaYinr42W8NkG36ps0=";
+  };
+
+  cargoPatches = [
+    # This patch introduces the Cargo.lock file, which was previously missing from the repository.
+    # This can be removed at the next release of the Screenly CLI. The patch was introduced in
+    # this PR: https://github.com/Screenly/cli/pull/139.
+    (fetchpatch {
+      url = "https://github.com/Screenly/cli/commit/898bd2e5e3a9653e3c3dde17e951469885734c40.patch";
+      hash = "sha256-Cqc1PHRhgS3zK19bSqpU2v+R3jSlOY6oaLJXpUy6+50=";
+      includes = [ "Cargo.lock" ];
+    })
+  ];
+
+  cargoHash = "sha256-TzJ56Wuk77qrxDLL17fYEj4i/YhAS6DRmjoqrzb+5AA=";
+
+  nativeBuildInputs = [
+    pkg-config
+    perl
+  ];
+
+  buildInputs = [
+    openssl
+  ] ++ lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.CoreFoundation
+    darwin.apple_sdk.frameworks.CoreServices
+    darwin.apple_sdk.frameworks.Security
+    darwin.apple_sdk.frameworks.SystemConfiguration
+  ];
+
+  meta = {
+    description = "Tools for managing digital signs and screens at scale";
+    homepage = "https://github.com/Screenly/cli";
+    license = lib.licenses.mit;
+    mainProgram = "screenly";
+    maintainers = with lib.maintainers; [ jnsgruk vpetersson ];
+  };
+}
