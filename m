From: "miyu" <tommybice1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixedit: init at 1.0.0
Date: Thu, 17 Oct 2024 00:13:25 +0000
Message-ID: <349169.patch.57a4aeab610d@nixpkgs.nixlore.dev>
In-Reply-To: <349169@nixpkgs.nixlore.dev>
References: <349169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349169/commits/57a4aeab610d41fb23d62a976378f3977db7a56a
X-GitHub-Login: fndov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixedit/package.nix | 73 +++++++++++++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/ni/nixedit/package.nix

diff --git a/pkgs/by-name/ni/nixedit/package.nix b/pkgs/by-name/ni/nixedit/package.nix
new file mode 100644
index 000000000000..c961b08f1320
--- /dev/null
+++ b/pkgs/by-name/ni/nixedit/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  bash,
+  fzf,
+  jq,
+  micro,
+  git,
+  nix-tree,
+  coreutils,
+  makeWrapper,
+  dialog,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nixedit";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "fndov";
+    repo = "nixedit";
+    rev = "72b7ca8933efbf0d4295b7c7704eac2fb66d9b69";
+    hash = "sha256-MUFzvb+pSNWQ1bKd15zaJt+0Z2aUg/7zeOdUH4GJRmk=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  buildInputs = [
+    bash
+    fzf
+    jq
+    micro
+    git
+    nix-tree
+    coreutils
+    dialog
+  ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+
+    # Move the script
+    mv src/nixedit.sh $out/bin/nixedit
+
+    # Ensure it is executable
+    chmod +x $out/bin/nixedit
+
+    # Wrap nixedit to include the necessary dependencies in PATH
+    wrapProgram $out/bin/nixedit --prefix PATH : \
+      "${lib.makeBinPath finalAttrs.buildInputs}"
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    if ! uname -a | grep "NixOS" > /dev/null; then
+      echo "This package can only be installed on NixOS."
+      exit 1
+    fi
+
+    $out/bin/nixedit --help > /dev/null
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/fndov/nixedit";
+    description = "A NixOS Multipurpose CLI/TUI Utility";
+    license = licenses.gpl3;
+    mainProgram = "nixedit";
+    maintainers = [ maintainers.miyu ];
+  };
+})
