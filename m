From: "oo-infty" <oo-infty@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-fluent: init at unstable-2024-03-30
Date: Thu, 19 Sep 2024 02:53:40 +0000
Message-ID: <342938.patch.86b1253269ab@nixpkgs.nixlore.dev>
In-Reply-To: <342938@nixpkgs.nixlore.dev>
References: <342938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342938/commits/86b1253269ab785eeab46c86c58e991e0e94d9cc
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit df8f8331a73e56662b061c051c7af32816d4dd94)
---
 pkgs/by-name/fc/fcitx5-fluent/package.nix | 38 +++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/fc/fcitx5-fluent/package.nix

diff --git a/pkgs/by-name/fc/fcitx5-fluent/package.nix b/pkgs/by-name/fc/fcitx5-fluent/package.nix
new file mode 100644
index 000000000000..532469bc69d6
--- /dev/null
+++ b/pkgs/by-name/fc/fcitx5-fluent/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  jdupes,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "fcitx5-fluent";
+  version = "0.4.0-unstable-2024-03-30";
+
+  src = fetchFromGitHub {
+    owner = "Reverier-Xu";
+    repo = "Fluent-fcitx5";
+    rev = "dc98bc13e8eadabed7530a68706f0a2a0a07340e";
+    hash = "sha256-d1Y0MUOofBxwyeoXxUzQHrngL1qnL3TMa5DhDki7Pk8=";
+  };
+
+  nativeBuildInputs = [ jdupes ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/fcitx5/themes
+    cp -r FluentDark FluentDark-solid FluentLight FluentLight-solid $out/share/fcitx5/themes
+    jdupes --quiet --link-soft --recurse $out/share
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "A fluent-design theme with blur effect and shadow";
+    homepage = "https://github.com/Reverier-Xu/Fluent-fcitx5";
+    license = licenses.mpl20;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ oo-infty ];
+  };
+}
