From: "jee-mj" <28581723+jee-mj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] rename `default.nix` to `package.nix`
Date: Wed, 02 Oct 2024 02:43:43 +0000
Message-ID: <345820.patch.23d0d6a8a00b@nixpkgs.nixlore.dev>
In-Reply-To: <345820@nixpkgs.nixlore.dev>
References: <345820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345820/commits/23d0d6a8a00b04a1ef58a71665c9b3d064297deb
X-GitHub-Login: jee-mj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/canarytail/default.nix | 59 --------------------------
 pkgs/by-name/ca/canarytail/package.nix | 59 ++++++++++++++++++++++++++
 2 files changed, 59 insertions(+), 59 deletions(-)
 delete mode 100644 pkgs/by-name/ca/canarytail/default.nix
 create mode 100644 pkgs/by-name/ca/canarytail/package.nix

diff --git a/pkgs/by-name/ca/canarytail/default.nix b/pkgs/by-name/ca/canarytail/default.nix
deleted file mode 100644
index 2f3f87f10ee7..000000000000
--- a/pkgs/by-name/ca/canarytail/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{ lib
-, stdenv
-, buildGoModule
-, fetchFromGitHub
-, installShellFiles
-, IOKit
-}:
-
-buildGoModule rec {
-  pname = "canarytail";
-  version = "0.1.1";
-  outputs = [
-    "out"
-  ];
-
-  src = fetchFromGitHub {
-    owner = "canarytail";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-WA/jhdCOpEuKKHKXhZyhbYx82iD/F3jHT6SlWKDaQjc=";
-  };
-
-  proxyVendor = true;
-  vendorHash = "sha256-u3xaiDcFE4Eh1kNClMHI18+j3KW9CkE5W5f9tIe8xtc=";
-
-  ldflags = [ "-s" "-w" "-X main.Version=v${version}" ];
-
-  # prevent `error: 'TARGET_OS_MAC' is not defined`
-  env.CGO_CFLAGS = "-Wno-undef-prefix";
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  buildInputs = lib.optionals stdenv.isDarwin [ IOKit ];
-
-  preCheck = ''
-    export HOME=$(mktemp -d)
-    mkdir -p $out/bin
-  '';
-
-  buildPhase = ''
-    go build -o $out/bin/canarytail ./cmd/canarytail.go
-  '';
-
-  postInstall = ''
-  '';
-
-  doCheck = false;
-
-  meta = with lib; {
-    description = "Official CanaryTail implementation in Golang for easy, trackable, standardized warrant canaries.";
-    longDescription = ''
-      CanaryTail CLI is a simple proof-of-concept implementation of the CanaryTail standard
-    '';
-    homepage = "https://github.com/canarytail/client";
-    license = licenses.gpl3Only;
-    maintainers = [ maintainers.mj ];
-    mainProgram = "canarytail";
-  };
-}
diff --git a/pkgs/by-name/ca/canarytail/package.nix b/pkgs/by-name/ca/canarytail/package.nix
new file mode 100644
index 000000000000..2f3f87f10ee7
--- /dev/null
+++ b/pkgs/by-name/ca/canarytail/package.nix
@@ -0,0 +1,59 @@
+{ lib
+, stdenv
+, buildGoModule
+, fetchFromGitHub
+, installShellFiles
+, IOKit
+}:
+
+buildGoModule rec {
+  pname = "canarytail";
+  version = "0.1.1";
+  outputs = [
+    "out"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "canarytail";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-WA/jhdCOpEuKKHKXhZyhbYx82iD/F3jHT6SlWKDaQjc=";
+  };
+
+  proxyVendor = true;
+  vendorHash = "sha256-u3xaiDcFE4Eh1kNClMHI18+j3KW9CkE5W5f9tIe8xtc=";
+
+  ldflags = [ "-s" "-w" "-X main.Version=v${version}" ];
+
+  # prevent `error: 'TARGET_OS_MAC' is not defined`
+  env.CGO_CFLAGS = "-Wno-undef-prefix";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  buildInputs = lib.optionals stdenv.isDarwin [ IOKit ];
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+    mkdir -p $out/bin
+  '';
+
+  buildPhase = ''
+    go build -o $out/bin/canarytail ./cmd/canarytail.go
+  '';
+
+  postInstall = ''
+  '';
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Official CanaryTail implementation in Golang for easy, trackable, standardized warrant canaries.";
+    longDescription = ''
+      CanaryTail CLI is a simple proof-of-concept implementation of the CanaryTail standard
+    '';
+    homepage = "https://github.com/canarytail/client";
+    license = licenses.gpl3Only;
+    maintainers = [ maintainers.mj ];
+    mainProgram = "canarytail";
+  };
+}
