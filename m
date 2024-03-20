From: "Simon Menke" <simon.menke@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rnd-name: init at 1.0.0
Date: Wed, 20 Mar 2024 17:11:30 +0000
Message-ID: <297493.patch.f570224278ab@nixpkgs.nixlore.dev>
In-Reply-To: <297493@nixpkgs.nixlore.dev>
References: <297493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297493/commits/f570224278abf044f7b03993ba6e584d8958f91b
X-GitHub-Login: fd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rn/rnd-name/package.nix | 33 ++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/rn/rnd-name/package.nix

diff --git a/pkgs/by-name/rn/rnd-name/package.nix b/pkgs/by-name/rn/rnd-name/package.nix
new file mode 100644
index 000000000000..6a60add9b9b3
--- /dev/null
+++ b/pkgs/by-name/rn/rnd-name/package.nix
@@ -0,0 +1,33 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, nix-update-script
+}:
+let
+  version = "1.0.0";
+in
+buildGoModule {
+  inherit version;
+  pname = "rnd-name";
+
+  src = fetchFromGitHub {
+    owner = "mrhenry";
+    repo = "rnd-name";
+    rev = "v${version}";
+    hash = "sha256-o3A7VDH6rpJmCBu8ZPfPllMm1rAN1tNrz2eUyd2Tjjs=";
+  };
+
+  vendorHash = null;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    platforms = lib.platforms.all;
+    mainProgram = "rnd-name";
+    description = "Random strings that are easy to recognize";
+    homepage = "https://github.com/mrhenry/rnd-name";
+    changelog = "https://github.com/mrhenry/rnd-name/releases/tag/v${version}";
+    license = lib.licenses.mit0;
+    maintainers = with lib.maintainers; [ fd ];
+  };
+}
