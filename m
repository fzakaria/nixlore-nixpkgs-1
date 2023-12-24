From: "ivan770" <ivan@ivan770.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zola: 0.17.2 -> 0.18.0
Date: Sun, 24 Dec 2023 03:03:11 +0000
Message-ID: <276411.patch.e8cfe721c7c8@nixpkgs.nixlore.dev>
In-Reply-To: <276411@nixpkgs.nixlore.dev>
References: <276411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276411/commits/e8cfe721c7c872b73bb20e944744d20b49be4f38
X-GitHub-Login: ivan770
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/zola/default.nix | 69 -------------------------
 pkgs/by-name/zo/zola/package.nix        | 55 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  4 --
 3 files changed, 55 insertions(+), 73 deletions(-)
 delete mode 100644 pkgs/applications/misc/zola/default.nix
 create mode 100644 pkgs/by-name/zo/zola/package.nix

diff --git a/pkgs/applications/misc/zola/default.nix b/pkgs/applications/misc/zola/default.nix
deleted file mode 100644
index 9a76eed6dff6..000000000000
--- a/pkgs/applications/misc/zola/default.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, fetchpatch
-, rustPlatform
-, cmake
-, pkg-config
-, openssl
-, oniguruma
-, CoreServices
-, installShellFiles
-, libsass
-, zola
-, testers
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "zola";
-  version = "0.17.2";
-
-  src = fetchFromGitHub {
-    owner = "getzola";
-    repo = "zola";
-    rev = "v${version}";
-    hash = "sha256-br7VpxkVMZ/TgwMaFbnVMOw9RemNjur/UYnloMoDzHs=";
-  };
-
-  cargoHash = "sha256-AAub8UwAvX3zNX+SM/T9biyNxFTgfqUQG/MUGfwWuno=";
-
-  patches = [
-    (fetchpatch {
-      name = "CVE-2023-40274.patch";
-      url = "https://github.com/getzola/zola/commit/fe1967fb0fe063b1cee1ad48820870ab2ecc0e5b.patch";
-      hash = "sha256-B/SVGhVX5hAbvMhBYO+mU5+xdZXU2JyS4uKmOj+aZuI=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    installShellFiles
-  ];
-  buildInputs = [
-    openssl
-    oniguruma
-    libsass
-  ] ++ lib.optionals stdenv.isDarwin [
-    CoreServices
-  ];
-
-  RUSTONIG_SYSTEM_LIBONIG = true;
-
-  postInstall = ''
-    installShellCompletion --cmd zola \
-      --bash <($out/bin/zola completion bash) \
-      --fish <($out/bin/zola completion fish) \
-      --zsh <($out/bin/zola completion zsh)
-  '';
-
-  passthru.tests.version = testers.testVersion { package = zola; };
-
-  meta = with lib; {
-    description = "A fast static site generator with everything built-in";
-    homepage = "https://www.getzola.org/";
-    changelog = "https://github.com/getzola/zola/raw/v${version}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [ dandellion dywedir _0x4A6F ];
-  };
-}
diff --git a/pkgs/by-name/zo/zola/package.nix b/pkgs/by-name/zo/zola/package.nix
new file mode 100644
index 000000000000..df32093d3ef3
--- /dev/null
+++ b/pkgs/by-name/zo/zola/package.nix
@@ -0,0 +1,55 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, rustPlatform
+, pkg-config
+, oniguruma
+, darwin
+, installShellFiles
+, zola
+, testers
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "zola";
+  version = "0.18.0";
+
+  src = fetchFromGitHub {
+    owner = "getzola";
+    repo = "zola";
+    rev = "v${version}";
+    hash = "sha256-kNlFmCqWEfU2ktAMxXNKe6dmAV25voHjHYaovBYsOu8=";
+  };
+
+  cargoHash = "sha256-JWYuolHh/qdWF+i6WTgz/uDrkQ6V+SDFhEzGGkUA0E4=";
+
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+  ];
+
+  buildInputs = [
+    oniguruma
+  ] ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
+    CoreServices SystemConfiguration
+  ]);
+
+  RUSTONIG_SYSTEM_LIBONIG = true;
+
+  postInstall = ''
+    installShellCompletion --cmd zola \
+      --bash <($out/bin/zola completion bash) \
+      --fish <($out/bin/zola completion fish) \
+      --zsh <($out/bin/zola completion zsh)
+  '';
+
+  passthru.tests.version = testers.testVersion { package = zola; };
+
+  meta = with lib; {
+    description = "A fast static site generator with everything built-in";
+    homepage = "https://www.getzola.org/";
+    changelog = "https://github.com/getzola/zola/raw/v${version}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ dandellion dywedir _0x4A6F ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3609d5da2ac2..2d776810d31e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36965,10 +36965,6 @@ with pkgs;
 
   zita-njbridge = callPackage ../applications/audio/zita-njbridge { };
 
-  zola = callPackage ../applications/misc/zola {
-    inherit (darwin.apple_sdk.frameworks) CoreServices;
-  };
-
   zoom-us = callPackage ../applications/networking/instant-messengers/zoom-us { };
 
   zotero = callPackage ../applications/office/zotero { };
