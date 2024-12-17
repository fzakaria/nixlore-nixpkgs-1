From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh-autosuggestions-abbreviations-strategy: init at 1.1.1
Date: Tue, 17 Dec 2024 19:42:40 +0000
Message-ID: <365976.patch.0c40b33a4a5b@nixpkgs.nixlore.dev>
In-Reply-To: <365976@nixpkgs.nixlore.dev>
References: <365976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365976/commits/0c40b33a4a5b939d71fe227fe0523346e04b22c5
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/zs/zsh-autosuggestions-abbreviations-strategy/package.nix

diff --git a/pkgs/by-name/zs/zsh-autosuggestions-abbreviations-strategy/package.nix b/pkgs/by-name/zs/zsh-autosuggestions-abbreviations-strategy/package.nix
new file mode 100644
index 000000000000..f4fe40c75ba5
--- /dev/null
+++ b/pkgs/by-name/zs/zsh-autosuggestions-abbreviations-strategy/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "zsh-autosuggestions-abbreviations-strategy";
+  version = "1.1.1";
+
+  src = fetchFromGitHub {
+    owner = "olets";
+    repo = "zsh-autosuggestions-abbreviations-strategy";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-j2Xx8EWcSRntY7gqK9X1/rn3siZgNdL7ht4CyfAA+yY=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    install *.zsh -Dt "$out/share/zsh/site-functions/"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Have zsh-autosuggestions suggest your zsh-abbr abbreviations";
+    homepage = "https://github.com/olets/zsh-autosuggestions-abbreviations-strategy";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ llakala ];
+    platforms = lib.platforms.all;
+  };
+})
