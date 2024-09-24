From: "Humaid Alqasimi" <git@huma.id>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gollama: init at v1.0.0
Date: Tue, 24 Sep 2024 17:02:08 +0000
Message-ID: <344252.patch.5cebae1bd0ce@nixpkgs.nixlore.dev>
In-Reply-To: <344252@nixpkgs.nixlore.dev>
References: <344252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344252/commits/5cebae1bd0ce5ad9ffb522c436c63ce7661c0eb5
X-GitHub-Login: humaidq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Humaid Alqasimi <git@huma.id>
---
 pkgs/by-name/go/gollama/package.nix | 31 +++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/go/gollama/package.nix

diff --git a/pkgs/by-name/go/gollama/package.nix b/pkgs/by-name/go/gollama/package.nix
new file mode 100644
index 000000000000..af3dab7b3a48
--- /dev/null
+++ b/pkgs/by-name/go/gollama/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+let
+  inherit (lib) licenses maintainers platforms;
+in
+buildGoModule rec {
+  pname = "gollama";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "Gaurav-Gosain";
+    repo = "gollama";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-bXL7FpWpK1uUR31Y16ZwTDayLi32p10SmXwif905RfA=";
+  };
+
+  vendorHash = "sha256-a1r61QfdZ0z0lVDojjJxHSlpaSZp8Ng4bt9XOgt1HIU=";
+
+  meta = {
+    description = "Your offline conversational AI companion";
+    homepage = "https://github.com/Gaurav-Gosain/gollama";
+    changelog = "https://github.com/Gaurav-Gosain/gollama/releases/tag/v${version}";
+    license = licenses.mit;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ humaidq ];
+    mainProgram = "gollama";
+  };
+}
