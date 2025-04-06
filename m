From: "Nurali Aslanbekov" <ilarvne@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] better-commits: init at 1.16.1
Date: Sun, 06 Apr 2025 00:07:33 +0000
Message-ID: <396449.patch.c68bb83cf7d2@nixpkgs.nixlore.dev>
In-Reply-To: <396449@nixpkgs.nixlore.dev>
References: <396449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396449/commits/c68bb83cf7d2482fbe61193a1477305ec54d3dc2
X-GitHub-Login: ilarvne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/better-commits/package.nix | 32 ++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/be/better-commits/package.nix

diff --git a/pkgs/by-name/be/better-commits/package.nix b/pkgs/by-name/be/better-commits/package.nix
new file mode 100644
index 000000000000..b29e209e3d64
--- /dev/null
+++ b/pkgs/by-name/be/better-commits/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nodejs,
+  nix-update-script,
+}:
+
+buildNpmPackage rec {
+  pname = "better-commits";
+  version = "1.16.1";
+
+  src = fetchFromGitHub {
+    owner = "Everduin94";
+    repo = "better-commits";
+    tag = "v${version}";
+    hash = "sha256-70PEcktGGck7egDmaIteFEMCNpo6ZuWyIVPiOywr2tc=";
+  };
+
+  npmDepsHash = "sha256-g34UutgT5315BpsQSuGGLIU6Ga+hpEz74HNLKKOB+ec=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "CLI for creating better commits following the conventional commits specification";
+    homepage = "https://github.com/Everduin94/better-commits";
+    license = licenses.mit;
+    maintainers = [ maintainers.ilarvne ];
+    platforms = platforms.unix;
+    mainProgram = "better-commits";
+  };
+}
