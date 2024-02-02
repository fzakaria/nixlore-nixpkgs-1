From: "Freya Arbjerg" <freya@arbjerg.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skrive: init at 0.10.0
Date: Fri, 02 Feb 2024 21:05:06 +0000
Message-ID: <285894.patch.695c4343dab7@nixpkgs.nixlore.dev>
In-Reply-To: <285894@nixpkgs.nixlore.dev>
References: <285894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285894/commits/695c4343dab78e44ff99154ff22a9aa5c3a4ab4c
X-GitHub-Login: freyacodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skrive/package.nix | 36 ++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/sk/skrive/package.nix

diff --git a/pkgs/by-name/sk/skrive/package.nix b/pkgs/by-name/sk/skrive/package.nix
new file mode 100644
index 000000000000..59b4094383e1
--- /dev/null
+++ b/pkgs/by-name/sk/skrive/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  installShellFiles,
+}:
+
+buildGoModule rec {
+  pname = "skrive";
+  version = "0.10.0";
+  src = fetchFromGitHub {
+    owner = "VanuPhantom";
+    repo = "skrive";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-thEq9mMQl9BNlc5PKbEjOoSsVO0ENSpDy0nQ7uplPus=";
+  };
+
+  vendorHash = "sha256-NLkrUaEpwvQhMcNcUbBiaPQKRocLT1RSwAIcMOrRdmg=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    mv skrive.1.man skrive.1
+    installManPage skrive.1
+  '';
+
+  meta = with lib; {
+    description = "Secure and sleek dosage logging for the terminal";
+    homepage = "https://github.com/VanuPhantom/skrive";
+    changelog = "https://github.com/VanuPhantom/skrive/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ freyacodes ];
+    mainProgram = "skrive";
+    platforms = platforms.all;
+  };
+}
