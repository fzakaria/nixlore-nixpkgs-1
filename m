From: "Hannes" <h@nnes.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] outfieldr: init at 1.1.0
Date: Thu, 15 May 2025 00:54:42 +0000
Message-ID: <407214.patch.7a5844a90239@nixpkgs.nixlore.dev>
In-Reply-To: <407214@nixpkgs.nixlore.dev>
References: <407214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407214/commits/7a5844a90239c576511efe450ebcbacd90b558b9
X-GitHub-Login: Hasnep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ou/outfieldr/package.nix | 34 +++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/ou/outfieldr/package.nix

diff --git a/pkgs/by-name/ou/outfieldr/package.nix b/pkgs/by-name/ou/outfieldr/package.nix
new file mode 100644
index 000000000000..e59a53dde728
--- /dev/null
+++ b/pkgs/by-name/ou/outfieldr/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  fetchFromGitLab,
+  stdenv,
+  zig_0_14,
+}:
+
+let
+  zig = zig_0_14;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "outfieldr";
+  version = "1.1.0";
+
+  src = fetchFromGitLab {
+    owner = "ve-nt";
+    repo = "outfieldr";
+    rev = finalAttrs.version;
+    hash = "sha256-Xz5BxwPWrZfDsWnvVR9KvHidbUdPsxy7b2ONiSZY+uk=";
+  };
+
+  nativeBuildInputs = [
+    zig.hook
+  ];
+
+  meta = {
+    description = "TLDR client written in Zig";
+    homepage = "https://gitlab.com/ve-nt/outfieldr";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hasnep ];
+    mainProgram = "tldr";
+    inherit (zig.meta) platforms;
+  };
+})
