From: "georgewhewell" <georgerw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] runpodctl: init at 1.14.4
Date: Mon, 01 Apr 2024 21:31:20 +0000
Message-ID: <300790.patch.daa4e17814bb@nixpkgs.nixlore.dev>
In-Reply-To: <300790@nixpkgs.nixlore.dev>
References: <300790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300790/commits/daa4e17814bb665af128e98429559f628d20ece5
X-GitHub-Login: georgewhewell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/by-name/ru/runpodctl/package.nix

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>

Update pkgs/by-name/ru/runpodctl/package.nix

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>

fix: runpodctl license

Update pkgs/by-name/ru/runpodctl/package.nix

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>

Update pkgs/by-name/ru/runpodctl/package.nix

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/by-name/ru/runpodctl/package.nix | 32 +++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ru/runpodctl/package.nix

diff --git a/pkgs/by-name/ru/runpodctl/package.nix b/pkgs/by-name/ru/runpodctl/package.nix
new file mode 100644
index 000000000000..729193992cae
--- /dev/null
+++ b/pkgs/by-name/ru/runpodctl/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "runpodctl";
+  version = "1.14.4";
+
+  src = fetchFromGitHub {
+    owner = "runpod";
+    repo = "runpodctl";
+    rev = "v${version}";
+    hash = "sha256-QU2gujECzT5mPkZi6siMO7IZRXNZHS0TchYxnG4Snj8=";
+  };
+
+  vendorHash = "sha256-8/OrM8zrisAfZdeo6FGP6+quKMwjxel1BaRIY+yJq5E=";
+
+  postInstall = ''
+    rm $out/bin/docs # remove the docs binary
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/runpod/runpodctl";
+    description = "CLI tool to automate / manage GPU pods for runpod.io";
+    changelog = "https://github.com/runpod/runpodctl/raw/v${version}/CHANGELOG.md";
+    license = licenses.gpl3;
+    maintainers = [ maintainers.georgewhewell ];
+    mainProgram = "runpodctl";
+  };
+}
