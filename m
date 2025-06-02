From: "Filip Czaplicki" <github@starsep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh-user-stars: init at 0-unstable-2021-11-15
Date: Mon, 02 Jun 2025 10:20:59 +0000
Message-ID: <413191.patch.edfda0ade02f@nixpkgs.nixlore.dev>
In-Reply-To: <413191@nixpkgs.nixlore.dev>
References: <413191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413191/commits/edfda0ade02f3b75a15215406b52f011caae803d
X-GitHub-Login: starsep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yiyu Zhou <yiyuzhou19@gmail.com>
---
 pkgs/by-name/gh/gh-user-stars/package.nix | 45 +++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/gh/gh-user-stars/package.nix

diff --git a/pkgs/by-name/gh/gh-user-stars/package.nix b/pkgs/by-name/gh/gh-user-stars/package.nix
new file mode 100644
index 000000000000..1fd37ffc942d
--- /dev/null
+++ b/pkgs/by-name/gh/gh-user-stars/package.nix
@@ -0,0 +1,45 @@
+{
+  stdenvNoCC,
+  lib,
+  fetchFromGitHub,
+  makeWrapper,
+  fzf,
+  gh,
+  jq,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "gh-user-stars";
+  version = "0-unstable-2021-11-15";
+
+  src = fetchFromGitHub {
+    owner = "korosuke613";
+    repo = "gh-user-stars";
+    rev = "1829ccdb28159e4924a22e533a5d8b81698dc218";
+    hash = "sha256-lXuoBbxd6bViMXpSiDxOoGuLCzrk2YmRotIBjKxmWrA=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 $src/libs.sh $out/share/gh-user-stars/libs.sh
+    install -Dm755 $src/gh-user-stars $out/bin/gh-user-stars
+    substituteInPlace $out/bin/gh-user-stars \
+        --replace-fail libs.sh ../share/gh-user-stars/libs.sh \
+        --replace-fail \''${extensionPath}/pid /tmp/gh-user-stars-pid
+    wrapProgram $out/bin/gh-user-stars \
+        --prefix PATH : ${lib.makeBinPath [ fzf gh jq ]}
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Displays an interactive and searchable list of your GitHub starred repositories";
+    homepage = "https://github.com/korosuke613/gh-user-stars";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ starsep ];
+    mainProgram = "gh-user-stars";
+  };
+}
