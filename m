From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pay-respects: init at 0.4.18
Date: Wed, 13 Nov 2024 16:00:08 +0000
Message-ID: <355694.patch.c09ee866a5b0@nixpkgs.nixlore.dev>
In-Reply-To: <355694@nixpkgs.nixlore.dev>
References: <355694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355694/commits/c09ee866a5b041fa0224bfe7453f8072f8a865e4
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/pa/pay-respects/package.nix | 27 ++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/pa/pay-respects/package.nix

diff --git a/pkgs/by-name/pa/pay-respects/package.nix b/pkgs/by-name/pa/pay-respects/package.nix
new file mode 100644
index 000000000000..50b0f6398a2a
--- /dev/null
+++ b/pkgs/by-name/pa/pay-respects/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  fetchFromGitea,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "pay-respects";
+  version = "0.4.18";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "iff";
+    repo = "pay-respects";
+    rev = "v${version}";
+    hash = "sha256-8YQgNOqZAMhn93rk0fw1SV02XhI/Wt9D5Rzo64cCs7s=";
+  };
+
+  cargoHash = "sha256-xLAJLwzX923E7Pzfwdw38moLOlY0Q4xK8himbKHQ7O8=";
+
+  meta = {
+    description = "Terminal command correction, alternative to `thefuck`, written in Rust";
+    homepage = "https://codeberg.org/iff/pay-respects";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ sigmasquadron ];
+    mainProgram = "pay-respects";
+  };
+}
