From: "RoseHobgoblin" <84164410+RoseHobgoblin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Create package.nix
Date: Fri, 01 Mar 2024 02:20:21 +0000
Message-ID: <292478.patch.7056c5af4f25@nixpkgs.nixlore.dev>
In-Reply-To: <292478@nixpkgs.nixlore.dev>
References: <292478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292478/commits/7056c5af4f259eb9c274bf2e2f3d0697ebfeebf3
X-GitHub-Login: RoseHobgoblin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-rose-pine/package.nix | 33 ++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/fc/fcitx5-rose-pine/package.nix

diff --git a/pkgs/by-name/fc/fcitx5-rose-pine/package.nix b/pkgs/by-name/fc/fcitx5-rose-pine/package.nix
new file mode 100644
index 000000000000..0d2db5bff5bd
--- /dev/null
+++ b/pkgs/by-name/fc/fcitx5-rose-pine/package.nix
@@ -0,0 +1,33 @@
+{ stdenvNoCC
+, fetchFromGitHub
+, lib
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "fcitx5-rose-pine";
+  version = "unstable-2024-03-01";
+
+  src = fetchFromGitHub {
+    owner = "rose-pine";
+    repo = "fcitx5";
+    rev = "148de09929c2e2f948376bb23bc25d72006403bc";
+    sha256 = "0gywb8ykb2j3zyr20w1mc3f5xfw2aw4v9b821d55w36ja753k52a";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -pv $out/share/fcitx5/themes/
+    cp -rv rose-pine* $out/share/fcitx5/themes/
+
+    runHook postInstall
+
+  '';
+
+  meta = with lib; {
+    description = "Fcitx5 themes based on Rosé Pine";
+    homepage = "https://github.com/rose-pine/fcitx5";
+    maintainers = with maintainers; [ RoseHobgoblin ];
+    platforms = platforms.all;
+  };
+})
