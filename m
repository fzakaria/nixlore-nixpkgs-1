From: "paumr" <paum@bdisk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] icann-rdap: init at 0.0.22
Date: Sat, 05 Jul 2025 15:33:35 +0000
Message-ID: <422729.patch.9378bf7e9343@nixpkgs.nixlore.dev>
In-Reply-To: <422729@nixpkgs.nixlore.dev>
References: <422729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422729/commits/9378bf7e9343c1a08a54ca8fde68bedb5b7f0281
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/icann-rdap/package.nix | 41 ++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/ic/icann-rdap/package.nix

diff --git a/pkgs/by-name/ic/icann-rdap/package.nix b/pkgs/by-name/ic/icann-rdap/package.nix
new file mode 100644
index 000000000000..b4fe5460059f
--- /dev/null
+++ b/pkgs/by-name/ic/icann-rdap/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "icann-rdap";
+  version = "0.0.22";
+
+  src = fetchFromGitHub {
+    owner = "icann";
+    repo = "icann-rdap";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-J8uvFTjFY7YrohxlD7UwzrQUUoHHEb5mzZoQ64XUQHY=";
+  };
+
+  cargoHash = "sha256-2R6GrcuksEOk8GiVkFhMljS12V2n0J1rCw9MCOtwMjA=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ openssl ];
+
+  env.OPENSSL_NO_VENDOR = true;
+
+  # https://github.com/icann/icann-rdap/issues/138
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
+  meta = {
+    description = "Official ICANN RDAP tools, containing cli client and server";
+    mainProgram = "rdap";
+    homepage = "https://github.com/icann/icann-rdap";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ paumr ];
+  };
+})
