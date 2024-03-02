From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] museum: init at 0-unstable-2024-03-02
Date: Sat, 02 Mar 2024 16:12:54 +0000
Message-ID: <292813.patch.ca3db88d2762@nixpkgs.nixlore.dev>
In-Reply-To: <292813@nixpkgs.nixlore.dev>
References: <292813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292813/commits/ca3db88d27622aab5ffaa9867e374c0215698fb2
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/museum/package.nix | 53 ++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/mu/museum/package.nix

diff --git a/pkgs/by-name/mu/museum/package.nix b/pkgs/by-name/mu/museum/package.nix
new file mode 100644
index 000000000000..c506824f1f67
--- /dev/null
+++ b/pkgs/by-name/mu/museum/package.nix
@@ -0,0 +1,53 @@
+{ buildGoModule
+, fetchFromGitHub
+, lib
+, libsodium
+, pkg-config
+}:
+
+buildGoModule rec {
+  pname = "museum";
+  version = "0-unstable-2024-03-02";
+
+  src = fetchFromGitHub {
+    owner = "ente-io";
+    repo = "ente";
+    sparseCheckout = [ "server" ];
+    rev = "44eb8353a289710ad7dc35a4abfa93feecfe40ac";
+    hash = "sha256-IZZ9cxpV55i8AA1POuidAZ7HjhXlr+xwKD/OqOeVpLk=";
+  };
+  sourceRoot = "${src.name}/server";
+
+  postPatch = ''
+    # otherwise go wants us to run "go mod tidy"
+    substituteInPlace go.mod \
+      --replace-fail "go 1.20" "go 1.21"
+  '';
+
+  # "go: inconsistent vendoring in /build/source/server"
+  proxyVendor = true;
+  vendorHash = "sha256-/1F7ClVQOKDxSauyMHS4EyoTh/3mAcULLrPzDfArNM4=";
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ libsodium ];
+
+  # fatal: "Not running tests in non-test environment"
+  doCheck = false;
+
+  postInstall = ''
+    mkdir -p $out/share/museum
+    cp -R configurations \
+      migrations \
+      mail-templates \
+      $out/share/museum
+  '';
+
+  meta = with lib; {
+    description = "API server for ente.io";
+    homepage = "https://github.com/ente-io/ente/tree/main/server";
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ surfaceflinger ];
+    mainProgram = "museum";
+    platforms = platforms.linux;
+  };
+}
