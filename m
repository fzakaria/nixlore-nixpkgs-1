From: "jee-mj" <28581723+jee-mj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] add canarytail
Date: Wed, 02 Oct 2024 02:43:41 +0000
Message-ID: <345820.patch.4abb62d52787@nixpkgs.nixlore.dev>
In-Reply-To: <345820@nixpkgs.nixlore.dev>
References: <345820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345820/commits/4abb62d5278761eea20a38aa82b162f36ccd2aba
X-GitHub-Login: jee-mj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix            |  6 +++
 pkgs/tools/security/canarytail/default.nix | 56 ++++++++++++++++++++++
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/tools/security/canarytail/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7ca840ec20f7..1234223b4c64 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13547,6 +13547,12 @@
     githubId = 4587373;
     name = "Mitchell Nordine";
   };
+  mj = {
+    email = "miraj@bhattarai.com.au";
+    github = "jee-mj";
+    githubId = 28581723;
+    name = "Miraj Bhattarai";
+  };
   mjanczyk = {
     email = "m@dragonvr.pl";
     github = "mjanczyk";
diff --git a/pkgs/tools/security/canarytail/default.nix b/pkgs/tools/security/canarytail/default.nix
new file mode 100644
index 000000000000..7523de7d9ab3
--- /dev/null
+++ b/pkgs/tools/security/canarytail/default.nix
@@ -0,0 +1,56 @@
+{ lib
+, stdenv
+, buildGoModule
+, fetchFromGitHub
+, installShellFiles
+, IOKit
+}:
+
+buildGoModule rec {
+  pname = "client";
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
+    description = "Terminal based graphical activity monitor inspired by gtop and vtop";
+    homepage = "https://github.com/canarytail/client";
+    license = licenses.gpl3Only;
+    maintainers = [ maintainers.mj ];
+    mainProgram = "canarytail";
+  };
+}
