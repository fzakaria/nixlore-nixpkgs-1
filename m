From: "Artyom Pertsovsky" <artyom@pertsovsky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keylight-cli: init at 1.0.0
Date: Tue, 07 Jan 2025 22:10:00 +0000
Message-ID: <371935.patch.f3b1b5902247@nixpkgs.nixlore.dev>
In-Reply-To: <371935@nixpkgs.nixlore.dev>
References: <371935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371935/commits/f3b1b59022479393373145f625b8dae33ce252bc
X-GitHub-Login: versality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix          |  6 ++++
 pkgs/by-name/ke/keylight-cli/package.nix | 38 ++++++++++++++++++++++++
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/ke/keylight-cli/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 078d0560ac24..695eb669eec0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -23915,6 +23915,12 @@
     githubId = 245573;
     name = "Dmitry Kalinkin";
   };
+  versality = {
+    email = "artyom@pertsovsky.com";
+    github = "versality";
+    githubId = 1486626;
+    name = "Artyom Pertsovsky";
+  };
   vglfr = {
     email = "vf.velt@gmail.com";
     github = "vglfr";
diff --git a/pkgs/by-name/ke/keylight-cli/package.nix b/pkgs/by-name/ke/keylight-cli/package.nix
new file mode 100644
index 000000000000..8814788e73df
--- /dev/null
+++ b/pkgs/by-name/ke/keylight-cli/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  babashka,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "keylight-cli";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "versality";
+    repo = "keylight-cli";
+    tag = "v${version}";
+    sha256 = "sha256-gzTvMBa7JVckxLnltlR5XOj6BBbfPXZei7Wj3f1n4Kw=";
+  };
+
+  buildInputs = [ babashka ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    install -Dm755 keylight.bb $out/bin/keylight
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "CLI tool to control Elgato Key Light devices";
+    homepage = "https://github.com/versality/keylight-cli";
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ versality ];
+    mainProgram = "keylight";
+    platforms = platforms.all;
+  };
+}
