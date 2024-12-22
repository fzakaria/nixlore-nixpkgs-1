From: "darwincereska" <157426553+darwincereska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] Formatted
Date: Sun, 22 Dec 2024 00:44:38 +0000
Message-ID: <367252.patch.af1cebee40ca@nixpkgs.nixlore.dev>
In-Reply-To: <367252@nixpkgs.nixlore.dev>
References: <367252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367252/commits/af1cebee40cac198dfca5d75c31b2f5872f76959
X-GitHub-Login: darwincereska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ah/ahoy/package.nix | 40 ++++++++++++--------------------
 1 file changed, 15 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/ah/ahoy/package.nix b/pkgs/by-name/ah/ahoy/package.nix
index 3e2f72447713..2b9093b65ddd 100644
--- a/pkgs/by-name/ah/ahoy/package.nix
+++ b/pkgs/by-name/ah/ahoy/package.nix
@@ -1,13 +1,13 @@
 {
- lib,
- fetchFromGitHub,
- buildGoModule,
- go,
- imagemagick
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  go,
+  imagemagick,
 }:
-buildGoModule rec{
-  pname="ahoy";
-  version="2.2.0";
+buildGoModule rec {
+  pname = "ahoy";
+  version = "2.2.0";
   src = fetchFromGitHub {
     owner = "ahoy-cli";
     repo = "ahoy";
@@ -15,28 +15,18 @@ buildGoModule rec{
     hash = "sha256-xwjfY9HudxVz3xEEyRPtWysbojtan56ABBL3KgG0J/8=";
   };
   vendorHash = null;
-  outputs = ["out"];
-  ldflags = ["-s -w -X main.version=${version} -X main.GitCommit= -X main.GitBranch= -X main.BuildTime="];
-  nativeBuildInputs = [go];
-  buildInputs = [imagemagick];
-  # buildPhase = ''
-  #   mkdir -p build
-  #   go build -ldflags "$LDFLAGS" -v -o build/ahoy
-  # '';
-  # installPhase = ''
-  #   mkdir -p $out/bin
-  #   chmod +x build/ahoy
-  #   cp build/ahoy $out/bin
-  # '';
-  # postInstall = ''
-  #     install -D $out/bin/ahoy $out/bin/ahoy
-  # '';
+  outputs = [ "out" ];
+  ldflags = [
+    "-s -w -X main.version=${version} -X main.GitCommit= -X main.GitBranch= -X main.BuildTime="
+  ];
+  nativeBuildInputs = [ go ];
+  buildInputs = [ imagemagick ];
   meta = {
     description = "Create self-documenting cli programs from YAML files. Easily wrap bash, grunt, npm, docker, (anything) to standardize your processes and make the lives of the people working on your project better.";
     homepage = "https://github.com/ahoy-cli/ahoy";
     changelog = "https://github.com/ahoy-cli/ahoy/releases/tag/${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [darwincereska];
+    maintainers = with lib.maintainers; [ darwincereska ];
     platforms = lib.platforms.linux;
     mainProgram = "ahoy";
   };
