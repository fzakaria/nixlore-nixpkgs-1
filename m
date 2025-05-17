From: "VnPower" <vnpower@loang.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pixivfe: init at 3.0.1
Date: Sat, 17 May 2025 12:41:38 +0000
Message-ID: <407928.patch.b6d77622f041@nixpkgs.nixlore.dev>
In-Reply-To: <407928@nixpkgs.nixlore.dev>
References: <407928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407928/commits/b6d77622f0419b912382a0759256445e949dffcc
X-GitHub-Login: vntsuyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixivfe/package.nix | 44 +++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/pi/pixivfe/package.nix

diff --git a/pkgs/by-name/pi/pixivfe/package.nix b/pkgs/by-name/pi/pixivfe/package.nix
new file mode 100644
index 000000000000..89e257a3d4f0
--- /dev/null
+++ b/pkgs/by-name/pi/pixivfe/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  fetchFromGitea,
+  buildGoModule,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "pixivfe";
+  version = "3.0.1";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "PixivFE";
+    repo = "PixivFE";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jqS/pkoPgg9QHD4m7NIN8XFRkWMLr1xkAUCn82FOr18=";
+    leaveDotGit = true;
+    postFetch = ''
+      cd "$out"
+      echo "$(git show -s --format=%cd --date=format:"%Y.%m.%d")-$(git rev-parse --short HEAD)" > $out/COMMIT
+      rm -rf .git
+    '';
+  };
+
+  vendorHash = "sha256-CckbPZCpGyIgkHgf7XqWeYj7d9ujnNWPVyeYS3QRd3c=";
+
+  subPackages = [ "." ];
+
+  preBuild = ''
+    ldflags+=" -X codeberg.org/pixivfe/pixivfe/config.revision=$(cat COMMIT)"
+  '';
+
+  # Tests are supposed to be run with an instance running
+  doCheck = false;
+
+  meta = {
+    description = "Open source alternative frontend for Pixiv";
+    homepage = "https://codeberg.org/PixivFE/PixivFE";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ vnpower ];
+    platforms = with lib.platforms; unix;
+    mainProgram = "pixivfe";
+  };
+})
