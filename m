From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pixivfe: init at 2.11
Date: Fri, 03 May 2024 05:47:16 +0000
Message-ID: <308720.patch.0fb375753829@nixpkgs.nixlore.dev>
In-Reply-To: <308720@nixpkgs.nixlore.dev>
References: <308720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308720/commits/0fb3757538295537e4c39659db0075a62cdcec1a
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/pi/pixivfe/package.nix | 50 +++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/pi/pixivfe/package.nix

diff --git a/pkgs/by-name/pi/pixivfe/package.nix b/pkgs/by-name/pi/pixivfe/package.nix
new file mode 100644
index 000000000000..4e08f9bbc97e
--- /dev/null
+++ b/pkgs/by-name/pi/pixivfe/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitea,
+  makeBinaryWrapper,
+}:
+
+buildGoModule rec {
+  pname = "pixivfe";
+  version = "2.11";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "VnPower";
+    repo = "PixivFE";
+    tag = "v${version}";
+    hash = "sha256-i5w+LagVrBsG3d6MMIyG8rgeyd3hlPkLhhW6O3CwF7g=";
+  };
+
+  vendorHash = "sha256-5TmvRzdDAxvsWPBJMXYg0hCleMK1sT0aGg5rdSOMUbU=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X codeberg.org/vnpower/pixivfe/v2/config.revision=1970.01.01-00000000"
+  ];
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  postInstall = ''
+    mkdir -p $out/share/pixivfe/i18n
+    cp -r ./i18n/locale $out/share/pixivfe/i18n
+    cp -r ./assets $out/share/pixivfe
+
+    wrapProgram $out/bin/pixivfe \
+      --chdir $out/share/pixivfe
+  '';
+
+  # FIXME: upstream has faulty tests
+  doCheck = false;
+
+  meta = {
+    description = "Privacy respecting frontend for Pixiv";
+    homepage = "https://codeberg.org/VnPower/PixivFE";
+    license = lib.licenses.agpl3Only;
+    mainProgram = "pixivfe";
+    maintainers = with lib.maintainers; [ Guanran928 ];
+    platforms = lib.platforms.linux;
+  };
+}
