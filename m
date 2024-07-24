From: "Vinny Meller" <vinnymeller@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-spice: init at 0.3.0
Date: Wed, 24 Jul 2024 02:03:53 +0000
Message-ID: <329556.patch.2678fe2aafb2@nixpkgs.nixlore.dev>
In-Reply-To: <329556@nixpkgs.nixlore.dev>
References: <329556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329556/commits/2678fe2aafb2b2059a3978390e8c5df1773b796f
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-spice/package.nix | 44 +++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/gi/git-spice/package.nix

diff --git a/pkgs/by-name/gi/git-spice/package.nix b/pkgs/by-name/gi/git-spice/package.nix
new file mode 100644
index 000000000000..ca58ac578aed
--- /dev/null
+++ b/pkgs/by-name/gi/git-spice/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  git,
+  nix-update-script,
+}:
+
+buildGoModule rec {
+  pname = "git-spice";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "abhinav";
+    repo = "git-spice";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-BYIq+12piA0WgfwVSB6P6CKC81icAY/P4/pv2ZMj5N8=";
+  };
+
+  vendorHash = "sha256-AIqy0OQsYRStbFLv2L8m4R0k1tr5fVM1FeMFn90yFoY=";
+
+  subPackages = [ "." ];
+
+  nativeCheckInputs = [ git ];
+
+  buildInputs = [ git ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main._version=${version}"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Manage stacked Git branches";
+    homepage = "https://abhinav.github.io/git-spice/";
+    changelog = "https://github.com/abhinav/git-spice/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.vinnymeller ];
+    mainProgram = "gs";
+  };
+}
