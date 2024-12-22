From: "darwincereska" <157426553+darwincereska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] Create package.nix for Ahoy
Date: Sun, 22 Dec 2024 00:44:37 +0000
Message-ID: <367252.patch.7b86e684dc2c@nixpkgs.nixlore.dev>
In-Reply-To: <367252@nixpkgs.nixlore.dev>
References: <367252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367252/commits/7b86e684dc2c8a3f39a61b7475016ecf11f972d1
X-GitHub-Login: darwincereska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ah/ahoy/package.nix | 43 ++++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/ah/ahoy/package.nix

diff --git a/pkgs/by-name/ah/ahoy/package.nix b/pkgs/by-name/ah/ahoy/package.nix
new file mode 100644
index 000000000000..3e2f72447713
--- /dev/null
+++ b/pkgs/by-name/ah/ahoy/package.nix
@@ -0,0 +1,43 @@
+{
+ lib,
+ fetchFromGitHub,
+ buildGoModule,
+ go,
+ imagemagick
+}:
+buildGoModule rec{
+  pname="ahoy";
+  version="2.2.0";
+  src = fetchFromGitHub {
+    owner = "ahoy-cli";
+    repo = "ahoy";
+    rev = "v${version}";
+    hash = "sha256-xwjfY9HudxVz3xEEyRPtWysbojtan56ABBL3KgG0J/8=";
+  };
+  vendorHash = null;
+  outputs = ["out"];
+  ldflags = ["-s -w -X main.version=${version} -X main.GitCommit= -X main.GitBranch= -X main.BuildTime="];
+  nativeBuildInputs = [go];
+  buildInputs = [imagemagick];
+  # buildPhase = ''
+  #   mkdir -p build
+  #   go build -ldflags "$LDFLAGS" -v -o build/ahoy
+  # '';
+  # installPhase = ''
+  #   mkdir -p $out/bin
+  #   chmod +x build/ahoy
+  #   cp build/ahoy $out/bin
+  # '';
+  # postInstall = ''
+  #     install -D $out/bin/ahoy $out/bin/ahoy
+  # '';
+  meta = {
+    description = "Create self-documenting cli programs from YAML files. Easily wrap bash, grunt, npm, docker, (anything) to standardize your processes and make the lives of the people working on your project better.";
+    homepage = "https://github.com/ahoy-cli/ahoy";
+    changelog = "https://github.com/ahoy-cli/ahoy/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [darwincereska];
+    platforms = lib.platforms.linux;
+    mainProgram = "ahoy";
+  };
+}
