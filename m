From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh-skyline: init at 0.1.3
Date: Wed, 08 Jan 2025 21:24:25 +0000
Message-ID: <372227.patch.52898d4fb9bd@nixpkgs.nixlore.dev>
In-Reply-To: <372227@nixpkgs.nixlore.dev>
References: <372227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372227/commits/52898d4fb9bd9b47ad6d7fec36fcf3b9d4ca40a6
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/gh-skyline/package.nix | 35 ++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/gh/gh-skyline/package.nix

diff --git a/pkgs/by-name/gh/gh-skyline/package.nix b/pkgs/by-name/gh/gh-skyline/package.nix
new file mode 100644
index 000000000000..21bd335c95f4
--- /dev/null
+++ b/pkgs/by-name/gh/gh-skyline/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule rec {
+  pname = "gh-skyline";
+  version = "0.1.3";
+
+  src = fetchFromGitHub {
+    owner = "github";
+    repo = "gh-skyline";
+    tag = "v${version}";
+    hash = "sha256-j8RAuujlze589+W+jvXJq1b7YX3uf+sd8qTvyZeKYUc=";
+  };
+
+  vendorHash = "sha256-rfv9KTTWs68pqSdgWo9dIn+PTe+77ZMOEhG0P37QwKo=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Generate a 3D model of your GitHub contribution history";
+    homepage = "https://github.com/github/gh-skyline";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ perchun ];
+    mainProgram = "gh-skyline";
+  };
+}
