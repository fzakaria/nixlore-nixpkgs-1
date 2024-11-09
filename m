From: "Kiara Grouwstra" <kiara.grouwstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hullcaster: init at 0.1.2
Date: Sat, 09 Nov 2024 13:21:24 +0000
Message-ID: <354765.patch.837d651b6ade@nixpkgs.nixlore.dev>
In-Reply-To: <354765@nixpkgs.nixlore.dev>
References: <354765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354765/commits/837d651b6ade863066f0a920d8dd25e9c77da8bf
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hullcaster/package.nix | 31 ++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/hu/hullcaster/package.nix

diff --git a/pkgs/by-name/hu/hullcaster/package.nix b/pkgs/by-name/hu/hullcaster/package.nix
new file mode 100644
index 000000000000..ec7d11575aec
--- /dev/null
+++ b/pkgs/by-name/hu/hullcaster/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "hullcaster";
+  version = "v0.1.2";
+
+  src = fetchFromGitHub {
+    owner = "gilcu3";
+    repo = "hullcaster";
+    rev = version;
+    hash = "sha256-TaELX/xMxm7OTmVnvkgEmdhnVrIlxSNqlE73+I5qxCc=";
+  };
+
+  cargoHash = "sha256-FeIZu/9yEk8U4a1AhqHyJBhpTP453km33FemwfhZckc=";
+
+  # work around error: Could not create filepath: /homeless-shelter/.local/share
+  checkFlags = [
+    "--skip gpodder::tests::gpodder"
+  ];
+
+  meta = {
+    description = "Terminal-based podcast manager built in Rust";
+    homepage = "https://github.com/gilcu3/hullcaster";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ kiara ];
+  };
+}
