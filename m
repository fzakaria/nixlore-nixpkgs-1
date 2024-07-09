From: "jigglycrumb" <1476865+jigglycrumb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rana: init at 0.5.4
Date: Tue, 09 Jul 2024 18:46:48 +0000
Message-ID: <325911.patch.0d6250a604ec@nixpkgs.nixlore.dev>
In-Reply-To: <325911@nixpkgs.nixlore.dev>
References: <325911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325911/commits/0d6250a604ecbb0637c4d1d8e3b90a489af73899
X-GitHub-Login: jigglycrumb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rana/package.nix | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/ra/rana/package.nix

diff --git a/pkgs/by-name/ra/rana/package.nix b/pkgs/by-name/ra/rana/package.nix
new file mode 100644
index 000000000000..2fa2df8272b7
--- /dev/null
+++ b/pkgs/by-name/ra/rana/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "rana";
+  version = "0.5.4";
+
+  src = fetchFromGitHub {
+    owner = "grunch";
+    repo = "rana";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-NgbWRuwD+nfNbB6WRbDjUPJneysb85z5eqXmU31U6Mo=";
+  };
+
+  cargoHash = "sha256-FMJisCR1bomswFHjIIu/24ywvQn1pv/7QHiEmaBV4a8=";
+
+  meta = {
+    description = "Nostr public key mining tool";
+    homepage = "https://github.com/grunch/rana";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jigglycrumb ];
+    mainProgram = "rana";
+  };
+}
