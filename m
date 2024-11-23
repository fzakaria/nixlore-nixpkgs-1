From: "genga" <genga898@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gssg: init at 0-unstable-2023-05-29
Date: Sat, 23 Nov 2024 04:38:34 +0000
Message-ID: <358312.patch.bb9fc9fba944@nixpkgs.nixlore.dev>
In-Reply-To: <358312@nixpkgs.nixlore.dev>
References: <358312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358312/commits/bb9fc9fba944d4f1535d5b9ff19b742a7a2f76d3
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gssg: add passthru script
---
 pkgs/by-name/gs/gssg/package.nix | 37 ++++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/gs/gssg/package.nix

diff --git a/pkgs/by-name/gs/gssg/package.nix b/pkgs/by-name/gs/gssg/package.nix
new file mode 100644
index 000000000000..ad71b49f0737
--- /dev/null
+++ b/pkgs/by-name/gs/gssg/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchFromSourcehut,
+  buildGoModule,
+  unstableGitUpdater,
+}:
+
+buildGoModule {
+  pname = "gssg";
+  version = "0-unstable-2023-05-29";
+
+  src = fetchFromSourcehut {
+    owner = "~gsthnz";
+    repo = "gssg";
+    rev = "fc755f281d750d0b022689d58d0f32e6799dfef8";
+    hash = "sha256-m0bVH6upLSA1dcxds3VJFFaSYs7YoMuoAmEe5qAUTmw=";
+  };
+
+  vendorHash = "sha256-NxfZbwKo8SY0XfWivQ42cNqIbJQ1EBsxPFr70ZU9G6E=";
+
+  ldFlags = [
+    "-s"
+    "-w"
+  ];
+
+  passthru = {
+    updateScript = unstableGitUpdater { };
+  };
+
+  meta = {
+    description = "Gemini static site generator";
+    homepage = "https://git.sr.ht/~gsthnz/gssg";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ genga898 ];
+    mainProgram = "gssg";
+  };
+}
