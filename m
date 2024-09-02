From: "diniamo" <diniamo53@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ani-skip: init at 1.0.1
Date: Mon, 02 Sep 2024 15:15:49 +0000
Message-ID: <339027.patch.268db320794c@nixpkgs.nixlore.dev>
In-Reply-To: <339027@nixpkgs.nixlore.dev>
References: <339027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339027/commits/268db320794c93e632614a88d77955085c823007
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ani-skip/package.nix | 55 ++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/an/ani-skip/package.nix

diff --git a/pkgs/by-name/an/ani-skip/package.nix b/pkgs/by-name/an/ani-skip/package.nix
new file mode 100644
index 000000000000..6302ec58ec2e
--- /dev/null
+++ b/pkgs/by-name/an/ani-skip/package.nix
@@ -0,0 +1,55 @@
+{
+  stdenvNoCC,
+  fetchFromGitHub,
+  makeWrapper,
+  gnugrep,
+  gnused,
+  curl,
+  fzf,
+  lib,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "ani-skip";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "synacktraa";
+    repo = "ani-skip";
+    rev = "refs/tags/${finalAttrs.version}";
+    hash = "sha256-VEEG3d6rwTAS7/+gBKHFKIg9zFfBu5eBOu6Z23621gM=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+  runtimeInputs = [
+    gnugrep
+    gnused
+    curl
+    fzf
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D skip.lua $out/share/mpv/scripts/skip.lua
+    install -Dm 755 ani-skip $out/bin/ani-skip
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    substituteInPlace $out/bin/ani-skip \
+      --replace-fail '--script-opts=%s' "--script=$out/share/mpv/scripts/skip.lua --script-opts=%s"
+
+    wrapProgram $out/bin/ani-skip \
+      --prefix PATH : ${lib.makeBinPath finalAttrs.runtimeInputs}
+  '';
+
+  meta = {
+    homepage = "https://github.com/synacktraa/ani-skip";
+    description = "Automated solution to bypassing anime opening and ending sequences";
+    mainProgram = "ani-skip";
+    license = lib.licenses.gpl3;
+    maintainers = [ lib.maintainers.diniamo ];
+    platforms = lib.platforms.unix;
+  };
+})
