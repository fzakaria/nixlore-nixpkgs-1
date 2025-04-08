From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] krillinai: init at 1.1.0
Date: Tue, 08 Apr 2025 20:04:12 +0000
Message-ID: <397203.patch.4efdaed72781@nixpkgs.nixlore.dev>
In-Reply-To: <397203@nixpkgs.nixlore.dev>
References: <397203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397203/commits/4efdaed72781c30ea8956c24f6146a6cd25d87f1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/krillinai/package.nix | 55 +++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/kr/krillinai/package.nix

diff --git a/pkgs/by-name/kr/krillinai/package.nix b/pkgs/by-name/kr/krillinai/package.nix
new file mode 100644
index 000000000000..901fea10e0e8
--- /dev/null
+++ b/pkgs/by-name/kr/krillinai/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  pkg-config,
+  xorg,
+  libGL,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "krillinai";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "krillinai";
+    repo = "KrillinAI";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-AAlefejME+XLERcDJDeVgzySVX+KGrCMt7PJyWaxnoM=";
+  };
+
+  vendorHash = "sha256-mpvypCZmvVVljftGpcV1aea3s7Xmhr0jLfKZIZ0nkX8=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    xorg.libXinerama
+    xorg.libXxf86vm
+    xorg.libXcursor
+    xorg.libXrandr
+    xorg.libX11
+    xorg.libXi
+    libGL
+  ];
+
+  # open g:\bin\AI\tasks\gdQRrtQP\srt_no_ts_1.srt: no such file or directory
+  doCheck = false;
+
+  postInstall = ''
+    mv $out/bin/desktop $out/bin/krillinai-desktop
+    mv $out/bin/server $out/bin/krillinai-server
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Video translation and dubbing tool";
+    homepage = "https://github.com/krillinai/KrillinAI";
+    changelog = "https://github.com/krillinai/KrillinAI/releases/tag/v${finalAttrs.version}";
+    mainProgram = "krillinai-desktop";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ emaryn ];
+  };
+})
