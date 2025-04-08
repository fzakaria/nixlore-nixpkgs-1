From: =?utf-8?q?=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91=F0=90=91=A9?= =?utf-8?q?=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] carpalx: init at 0.12
Date: Tue, 08 Apr 2025 16:14:16 +0000
Message-ID: <397165.patch.3a832ca64bd6@nixpkgs.nixlore.dev>
In-Reply-To: <397165@nixpkgs.nixlore.dev>
References: <397165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397165/commits/3a832ca64bd6cf6593e897b686e7535512098a1c
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/carpalx/package.nix | 62 +++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/ca/carpalx/package.nix

diff --git a/pkgs/by-name/ca/carpalx/package.nix b/pkgs/by-name/ca/carpalx/package.nix
new file mode 100644
index 000000000000..bdd73dd51e95
--- /dev/null
+++ b/pkgs/by-name/ca/carpalx/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  fetchzip,
+  stdenvNoCC,
+  perl,
+}:
+
+let
+  perlWithPkgs = perl.withPackages (
+    ps: with ps; [
+      ConfigGeneral
+      GD
+      MathVecStat
+      SetIntSpan
+    ]
+  );
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "carpalx";
+  version = "0.12";
+
+  src = fetchzip {
+    url = "https://mk.bcgsc.ca/carpalx/distribution/carpalx-${finalAttrs.version}.tgz";
+    hash = "sha256-7OQUWr+kEqwNYtltut/KQvq8n4gH0hB2XpY6ZUg4icQ=";
+  };
+
+  buildInputs = [ perlWithPkgs ];
+
+  outputs = [
+    "bin"
+    "corpus" # corpus of English-in-Latin-script documents
+    "etc" # includes tutorials
+    "out"
+  ];
+
+  postInstall = ''
+    cp -Tr "$src" "$out"
+    cp -Tr "$src/bin" "$bin"
+    cp -Tr "$src/corpus" "$corpus"
+    cp -Tr "$src/etc" "$etc"
+  '';
+
+  meta = {
+    homepage = "https://mk.bcgsc.ca/carpalx/";
+    mainProgram = "carpalx";
+    license = lib.licenses.gpl2Plus;
+    description = "Keyboard layout optimizer — save your carpals";
+    longDescription = ''
+      The carpalx project introduces a quantitative model for typing effort and
+      applies it to (a) evaluate QWERTY and popular alternatives, such as
+      Dvorak and Colemak and (b) find the keyboard layouts that minimize typing
+      effort for a given set of input documents. In the work presented here,
+      these documents are English text, but they can be anything, such as
+      corpora in French, Spanish and even programming languages, like C or
+      Python.
+
+      While there are many alternate layouts, the Carpalx project proposes new
+      layouts and a fully-baked parametric model of typing effort. Way!
+    '';
+    maintainers = with lib.maintainers; [ toastal ];
+  };
+})
