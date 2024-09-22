From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iwqr: init at 0.1.1
Date: Sun, 22 Sep 2024 21:54:22 +0000
Message-ID: <343813.patch.3872fa981452@nixpkgs.nixlore.dev>
In-Reply-To: <343813@nixpkgs.nixlore.dev>
References: <343813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343813/commits/3872fa981452040e37564a056deb311641998a55
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/iw/iwqr/package.nix | 38 ++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/iw/iwqr/package.nix

diff --git a/pkgs/by-name/iw/iwqr/package.nix b/pkgs/by-name/iw/iwqr/package.nix
new file mode 100644
index 000000000000..5609c70d4c3b
--- /dev/null
+++ b/pkgs/by-name/iw/iwqr/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitea,
+  nix-update-script,
+  testers,
+  iwqr,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "iwqr";
+  version = "0.1.1";
+
+  src = fetchFromGitea {
+    domain = "git.kroner.dev";
+    owner = "kreny";
+    repo = "iwqr";
+    rev = "v${version}";
+    hash = "sha256-z9CjCJvi6MlZGghZKx13gGSKwUnECAf0cr9P2ABskh0=";
+  };
+
+  cargoHash = "sha256-EFen2x/+a5xLsDmodNCkuGBR7+Oy2fdXcxzANLcWWZs=";
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      package = iwqr;
+    };
+  };
+
+  meta = with lib; {
+    description = "Tool for generating qr codes for iwd networks";
+    homepage = "https://git.kroner.dev/kreny/iwqr";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ h7x4 ];
+    mainProgram = "iwqr";
+  };
+}
