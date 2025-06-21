From: "Myzel394" <github.7a2op@simplelogin.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh-copilot: 0-unstable-2025-06-21
Date: Sat, 21 Jun 2025 17:04:22 +0000
Message-ID: <418801.patch.0d7ee360fed8@nixpkgs.nixlore.dev>
In-Reply-To: <418801@nixpkgs.nixlore.dev>
References: <418801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418801/commits/0d7ee360fed8ce34563da3ac79b733bff887f37c
X-GitHub-Login: Myzel394
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Myzel394 <github.7a2op@simplelogin.co>
---
 pkgs/by-name/zs/zsh-copilot/package.nix | 36 +++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/zs/zsh-copilot/package.nix

diff --git a/pkgs/by-name/zs/zsh-copilot/package.nix b/pkgs/by-name/zs/zsh-copilot/package.nix
new file mode 100644
index 000000000000..3acbbba19101
--- /dev/null
+++ b/pkgs/by-name/zs/zsh-copilot/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitea,
+  jq,
+  curl,
+  makeWrapper,
+}:
+stdenvNoCC.mkDerivation {
+  pname = "zsh-copilot";
+  version = "0-unstable-2025-06-21";
+
+  src = fetchFromGitea {
+    domain = "git.myzel394.app";
+    owner = "Myzel394";
+    repo = "zsh-copilot";
+    rev = "be5b24d5bec678baf6c88fec1d8282a50fa7a8a1";
+    hash = "sha256-kvkS2BxwyP68tSjV9KZtaqaj7FB2ZjoZYEKqN5pzZzU";
+  };
+
+  dontBuild = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+  installPhase = ''
+    runHook preInstall
+    install -D $src/zsh-copilot.plugin.zsh --target-directory $out/share/zsh/plugins/zsh-copilot
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "The Copilot that lives in your shell. Type in your thoughts, press ^Z and let the AI do it's magic";
+    homepage = "https://git.myzel394.com/Myzel394/zsh-copilot";
+    maintainers = [ lib.maintainers.myzel394 ];
+    platforms = lib.platforms.unix;
+  };
+}
