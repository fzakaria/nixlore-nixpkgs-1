From: "genga" <genga898@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tpm-fido: init at 0-unstable-2024-10-30
Date: Wed, 30 Oct 2024 05:15:02 +0000
Message-ID: <352282.patch.5e526681a7df@nixpkgs.nixlore.dev>
In-Reply-To: <352282@nixpkgs.nixlore.dev>
References: <352282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352282/commits/5e526681a7dfb7e66a22e04676bc89f27df9e5e3
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tpm-fido: update
---
 pkgs/by-name/tp/tpm-fido/package.nix | 37 ++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/tp/tpm-fido/package.nix

diff --git a/pkgs/by-name/tp/tpm-fido/package.nix b/pkgs/by-name/tp/tpm-fido/package.nix
new file mode 100644
index 000000000000..8fd67b27d920
--- /dev/null
+++ b/pkgs/by-name/tp/tpm-fido/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  pinentry-tty,
+}:
+
+buildGoModule {
+  pname = "tpm-fido";
+  version = "0-unstable-2024-10-30";
+
+  src = fetchFromGitHub {
+    owner = "psanford";
+    repo = "tpm-fido";
+    rev = "5f8828b82b58f9badeed65718fca72bc31358c5c";
+    hash = "sha256-Yfr5B4AfcBscD31QOsukamKtEDWC9Cx2ee4L6HM2554=";
+  };
+
+  vendorHash = "sha256-qm/iDc9tnphQ4qooufpzzX7s4dbnUbR9J5L770qXw8Y=";
+
+  buildInputs = [
+    pinentry-tty
+  ];
+
+  ldFlags = [
+    "-s "
+    "-w"
+  ];
+
+  meta = {
+    description = "WebAuthn/U2F token protected by a TPM";
+    homepage = "https://github.com/psanford/tpm-fido";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ genga898 ];
+    mainProgram = "tpm-fido";
+  };
+}
