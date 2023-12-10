From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-git: init at 5.11.0
Date: Sun, 10 Dec 2023 02:58:44 +0000
Message-ID: <273259.patch.74d16b43f854@nixpkgs.nixlore.dev>
In-Reply-To: <273259@nixpkgs.nixlore.dev>
References: <273259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273259/commits/74d16b43f854b617d256cb74d057db4fcd2332f9
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-git/package.nix | 43 ++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/go/go-git/package.nix

diff --git a/pkgs/by-name/go/go-git/package.nix b/pkgs/by-name/go/go-git/package.nix
new file mode 100644
index 000000000000..df9284d3784e
--- /dev/null
+++ b/pkgs/by-name/go/go-git/package.nix
@@ -0,0 +1,43 @@
+{ buildGoModule
+, fetchFromGitHub
+, lib
+, testers
+, go-git
+}:
+
+buildGoModule rec {
+  pname = "go-git";
+  version = "5.11.0";
+
+  src = fetchFromGitHub {
+    owner = "go-git";
+    repo = "go-git";
+    rev = "v${version}";
+    hash = "sha256-Yv66aYs2Pkl1qj/+oknTJtd3ez5y9MI2FE2dNJwxo3o=";
+  };
+
+  vendorHash = "sha256-bmbv/9MWh6c1VZ/BPe+GDUpMlc4KPi4VQmcS9Xggc8s=";
+
+  modRoot = "cli/go-git";
+
+  CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${version}"
+  ];
+
+  passthru.tests.version = testers.testVersion {
+    package = go-git;
+    command = "go-git version";
+  };
+
+  meta = with lib;  {
+    description = "A highly extensible Git implementation in pure Go";
+    homepage = "https://github.com/go-git/go-git";
+    license = lib.licenses.asl20;
+    maintainers = with maintainers; [ aaronjheng ];
+    mainProgram = "go-git";
+  };
+}
