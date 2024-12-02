From: "Louis Orleans" <louis@orleans.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] fishPlugins.nvm: init at 2.2.16
Date: Mon, 02 Dec 2024 19:20:41 +0000
Message-ID: <361183.patch.a8a16d2bed54@nixpkgs.nixlore.dev>
In-Reply-To: <361183@nixpkgs.nixlore.dev>
References: <361183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361183/commits/a8a16d2bed54f46fa797c56dc07787dd965170c8
X-GitHub-Login: dudeofawesome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/default.nix |  2 ++
 pkgs/shells/fish/plugins/nvm.nix     | 35 ++++++++++++++++++++++++++++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/shells/fish/plugins/nvm.nix

diff --git a/pkgs/shells/fish/plugins/default.nix b/pkgs/shells/fish/plugins/default.nix
index 3b6d7673b006..f47ef44c29da 100644
--- a/pkgs/shells/fish/plugins/default.nix
+++ b/pkgs/shells/fish/plugins/default.nix
@@ -56,6 +56,8 @@ lib.makeScope newScope (self: with self; {
 
   node-version = callPackage ./node-version.nix { };
 
+  nvm = callPackage ./nvm.nix { };
+
   pisces = callPackage ./pisces.nix { };
 
   plugin-git = callPackage ./plugin-git.nix { };
diff --git a/pkgs/shells/fish/plugins/nvm.nix b/pkgs/shells/fish/plugins/nvm.nix
new file mode 100644
index 000000000000..0e43b96d1219
--- /dev/null
+++ b/pkgs/shells/fish/plugins/nvm.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildFishPlugin,
+  fetchFromGitHub,
+  gitUpdater,
+  fishtape_3,
+}:
+
+buildFishPlugin rec {
+  pname = "nvm";
+  version = "2.2.16";
+
+  src = fetchFromGitHub {
+    owner = "jorgebucaran";
+    repo = "${pname}.fish";
+    rev = "refs/tags/${version}";
+    hash = "sha256-GTEkCm+OtxMS3zJI5gnFvvObkrpepq1349/LcEPQRDo=";
+  };
+
+  meta = {
+    inherit (src.meta) homepage;
+    description = "Node.js version manager crafted just for Fish";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dudeofawesome ];
+  };
+
+  passthru = {
+    updateScript = gitUpdater { };
+  };
+
+  checkPlugins = [ fishtape_3 ];
+  checkPhase = ''
+    fishtape tests/*.fish
+  '';
+}
