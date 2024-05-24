From: "Andrey Shaat" <104313094+ASHGOLDOFFICIAL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] firefox-gnome-theme: init at 131
Date: Fri, 24 May 2024 08:48:47 +0000
Message-ID: <314231.patch.28674ef83a92@nixpkgs.nixlore.dev>
In-Reply-To: <314231@nixpkgs.nixlore.dev>
References: <314231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314231/commits/28674ef83a9273b60ca242c04740ff499a070312
X-GitHub-Login: ASHGOLDOFFICIAL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fi/firefox-gnome-theme/package.nix        | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/fi/firefox-gnome-theme/package.nix

diff --git a/pkgs/by-name/fi/firefox-gnome-theme/package.nix b/pkgs/by-name/fi/firefox-gnome-theme/package.nix
new file mode 100644
index 000000000000..f339fd97aead
--- /dev/null
+++ b/pkgs/by-name/fi/firefox-gnome-theme/package.nix
@@ -0,0 +1,42 @@
+{ lib, stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation (finalAttr: {
+  pname = "firefox-gnome-theme";
+  version = "131";
+
+  src = fetchFromGitHub {
+    owner = "rafaelmardojai";
+    repo = "firefox-gnome-theme";
+    rev = "refs/tags/v${finalAttr.version}";
+    hash = "sha256-nf+0/UR5TZArp3Dn3NS3nB+ZGqecTOTOZRCFM3a1veM=";
+  };
+
+  outputs = [ "out" "doc" ];
+
+  strictDeps = true;
+
+  # Only copy necessary files
+  installPhase = ''
+    runHook preInstall
+
+    install -d $out
+    cp -ra ./configuration ./theme ./icon.svg ./userChrome.css ./userContent.css -t $out
+    install -Dm 644 ./README.md -t $doc/share/doc/firefox-gnome-theme/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "GNOME theme for Firefox";
+    longDescription = ''
+      A GNOME theme for Firefox.
+      This theme follows latest GNOME Adwaita style.
+    '';
+    homepage = "https://github.com/rafaelmardojai/firefox-gnome-theme";
+    downloadPage =
+      "https://github.com/rafaelmardojai/firefox-gnome-theme/releases";
+    license = lib.licenses.unlicense;
+    maintainers = with lib.maintainers; [ ashgoldofficial ];
+    platforms = lib.platforms.all;
+  };
+})
