From: "Guillaume Maudoux" <guillaume.maudoux@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] container-diff: init at 0.19.0
Date: Tue, 05 Mar 2024 12:55:17 +0000
Message-ID: <293497.patch.4b30fe00b6ef@nixpkgs.nixlore.dev>
In-Reply-To: <293497@nixpkgs.nixlore.dev>
References: <293497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293497/commits/4b30fe00b6ef593fc5d01fa9ddb4977fb8bdbf65
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/container-diff/package.nix | 52 ++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/co/container-diff/package.nix

diff --git a/pkgs/by-name/co/container-diff/package.nix b/pkgs/by-name/co/container-diff/package.nix
new file mode 100644
index 000000000000..c57f36915cbe
--- /dev/null
+++ b/pkgs/by-name/co/container-diff/package.nix
@@ -0,0 +1,52 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, buildGoModule
+, installShellFiles
+, testers
+, container-diff
+}:
+
+buildGoModule rec {
+  pname = "container-diff";
+  version = "0.19.0";
+
+  src = fetchFromGitHub {
+    owner = "GoogleContainerTools";
+    repo = "container-diff";
+    rev = "v${version}";
+    hash = "sha256-oihyH4anPDV3vMna7ZKg+5cn9QQVgrUw4qUi2qcyv0w=";
+  };
+
+  vendorHash = "sha256-aHF1y8/aoXQ73TwSPymj4yngfeyMB48u6/2Kz4JV/qk=";
+
+  ldflags = [
+    "-s" "-w"
+    "-X github.com/GoogleContainerTools/container-diff/pkg/version.version=${version}"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  doCheck = false; # uses network
+
+  postInstall = lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''
+    for shell in bash fish zsh; do
+      $out/bin/container-diff completion $shell > container-diff.$shell
+      installShellCompletion container-diff.$shell
+    done
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    package = container-diff;
+    version = "v${version}";
+    command = "${container-diff}/bin/container-diff version";
+  };
+
+  meta = {
+    description = "A tool to diff your Docker containers.";
+    homepage = "https://github.com/GoogleContainerTools/container-diff";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ layus ]; # feel free to take ownership ;)
+  };
+}
