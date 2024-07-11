From: "Aaron Kaiser" <a_kaiser@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oqs-provider: init at 0.6.1
Date: Thu, 11 Jul 2024 20:06:11 +0000
Message-ID: <326373.patch.c6c5e5cd67bf@nixpkgs.nixlore.dev>
In-Reply-To: <326373@nixpkgs.nixlore.dev>
References: <326373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326373/commits/c6c5e5cd67bf448c7cb70777ba6f18302f8f75fd
X-GitHub-Login: Rixxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oq/oqs-provider/package.nix | 59 ++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/oq/oqs-provider/package.nix

diff --git a/pkgs/by-name/oq/oqs-provider/package.nix b/pkgs/by-name/oq/oqs-provider/package.nix
new file mode 100644
index 000000000000..84ffce3f8f5c
--- /dev/null
+++ b/pkgs/by-name/oq/oqs-provider/package.nix
@@ -0,0 +1,59 @@
+{ stdenv
+, fetchFromGitHub
+, cmake
+, openssl
+, liboqs
+, lib
+, nix-update-script
+}:
+stdenv.mkDerivation (finalAttrs: {
+  name = "oqs-provider";
+  version = "0.6.1";
+
+  src = fetchFromGitHub {
+    owner = "open-quantum-safe";
+    repo  = "oqs-provider";
+    rev = finalAttrs.version;
+    hash = "sha256-AW0rOszXm9Hy55b2fQ2mpZulhXjYwvztwL6DIFgIzjA=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    openssl
+    liboqs
+  ];
+
+  nativeCheckInputs = [ openssl.bin ];
+
+  configureFlags = [ "--with-modulesdir=$$out/lib/ossl-modules" ];
+
+  postPatch = ''
+    echo ${finalAttrs.version} > VERSION
+  '';
+
+  preInstall = ''
+    mkdir -p "$out"
+    for dir in "$out" "${openssl.out}"; do
+      mkdir -p .install/"$(dirname -- "$dir")"
+      ln -s "$out" ".install/$dir"
+    done
+    export DESTDIR="$(realpath .install)"
+  '';
+
+  enableParallelInstalling = false;
+
+  doCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    homepage = "https://github.com/open-quantum-safe/oqs-provider";
+    description = "Open Quantum Safe provider for OpenSSL (3.x)";
+    license = licenses.mit;
+    maintainers = with maintainers; [ rixxc ];
+    platforms = platforms.all;
+  };
+})
