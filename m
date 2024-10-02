From: "jee-mj" <28581723+jee-mj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] move to preferred location in repo, update meta information
Date: Wed, 02 Oct 2024 02:43:42 +0000
Message-ID: <345820.patch.321e301dddc8@nixpkgs.nixlore.dev>
In-Reply-To: <345820@nixpkgs.nixlore.dev>
References: <345820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345820/commits/321e301dddc84b9bd5ff4512ee3cf78d0f756e35
X-GitHub-Login: jee-mj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/canarytail/default.nix     | 59 ++++++++++++++++++++++
 pkgs/tools/security/canarytail/default.nix | 56 --------------------
 2 files changed, 59 insertions(+), 56 deletions(-)
 create mode 100644 pkgs/by-name/ca/canarytail/default.nix
 delete mode 100644 pkgs/tools/security/canarytail/default.nix

diff --git a/pkgs/by-name/ca/canarytail/default.nix b/pkgs/by-name/ca/canarytail/default.nix
new file mode 100644
index 000000000000..2f3f87f10ee7
--- /dev/null
+++ b/pkgs/by-name/ca/canarytail/default.nix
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
diff --git a/pkgs/tools/security/canarytail/default.nix b/pkgs/tools/security/canarytail/default.nix
deleted file mode 100644
index 7523de7d9ab3..000000000000
--- a/pkgs/tools/security/canarytail/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{ lib
-, stdenv
-, buildGoModule
-, fetchFromGitHub
-, installShellFiles
-, IOKit
-}:
-
-buildGoModule rec {
-  pname = "client";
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
-    description = "Terminal based graphical activity monitor inspired by gtop and vtop";
-    homepage = "https://github.com/canarytail/client";
-    license = licenses.gpl3Only;
-    maintainers = [ maintainers.mj ];
-    mainProgram = "canarytail";
-  };
-}
