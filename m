From: "Frederic Ruget" <fred@atlant.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] base91: init at 0.1.0
Date: Tue, 20 May 2025 23:07:30 +0000
Message-ID: <409224.patch.77829dad796f@nixpkgs.nixlore.dev>
In-Reply-To: <409224@nixpkgs.nixlore.dev>
References: <409224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409224/commits/77829dad796f05b7970a4c148b29b650d6e375ad
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/base91/package.nix | 37 ++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/ba/base91/package.nix

diff --git a/pkgs/by-name/ba/base91/package.nix b/pkgs/by-name/ba/base91/package.nix
new file mode 100644
index 000000000000..fce0ceb29b60
--- /dev/null
+++ b/pkgs/by-name/ba/base91/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "base91";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "douzebis";
+    repo = "base91";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-Lx569OtNU0z884763FSByH0yXIq6GzeXyp5NVvMejco="; # update as needed
+  };
+
+  makeFlags = [
+    "-C"
+    "src"
+    "all"
+  ];
+  installFlags = [
+    "-C"
+    "src"
+    "install"
+    "prefix=$(out)"
+  ];
+
+  meta = {
+    description = "CLI tool for encoding binary data as ASCII characters";
+    homepage = "https://github.com/douzebis/base91";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ douzebis ];
+    platforms = lib.platforms.unix;
+  };
+})
