From: "Preston Hunt" <me@prestonhunt.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thumbsup: init at 2.18.0
Date: Sat, 17 Feb 2024 18:25:52 +0000
Message-ID: <289590.patch.5280ba7b4af7@nixpkgs.nixlore.dev>
In-Reply-To: <289590@nixpkgs.nixlore.dev>
References: <289590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289590/commits/5280ba7b4af7542c0b0c9e21ea0e2dd271a8943e
X-GitHub-Login: presto8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thumbsup/package.nix | 40 ++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/th/thumbsup/package.nix

diff --git a/pkgs/by-name/th/thumbsup/package.nix b/pkgs/by-name/th/thumbsup/package.nix
new file mode 100644
index 000000000000..e7a5a9d93d2e
--- /dev/null
+++ b/pkgs/by-name/th/thumbsup/package.nix
@@ -0,0 +1,40 @@
+{ buildNpmPackage
+, fetchFromGitHub
+, lib
+, nodejs
+, imagemagick
+, graphicsmagick
+, exiftool
+}:
+
+buildNpmPackage rec {
+  pname = "thumbsup";
+  version = "2.18.0";
+
+  src = fetchFromGitHub {
+    owner = "thumbsup";
+    repo = "thumbsup";
+    rev = "v${version}";
+    hash = "sha256-q3zeIdGGrv9thJiTjaNFbq3bTEq2i91KR6yXIzHLQ24=";
+  };
+
+  npmDepsHash = "sha256-dyA0cmO6yCn5ZFhTEQXTuQyr8UrrW6WasrA9kqqUlC8=";
+
+  buildInputs = [
+    nodejs
+    imagemagick
+    graphicsmagick
+    exiftool
+  ];
+
+  dontNpmBuild = true;
+
+  meta = with lib; {
+    description = "Static web galleries for all your photos and videos";
+    homepage = "https://thumbsup.github.io/";
+    changelog = "https://github.com/thumbsup/thumbsup/releases/tag/v${version}";
+    license = licenses.mit;
+    mainProgram = "thumbsup";
+    maintainers = [ maintainers.presto8 ];
+  };
+}
