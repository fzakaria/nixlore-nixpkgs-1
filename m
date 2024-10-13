From: "nixedit" <miyu@allthingslinux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] nixedit: init at 1.0.0
Date: Sun, 13 Oct 2024 10:21:20 +0000
Message-ID: <348231.patch.9e32b4bf17ca@nixpkgs.nixlore.dev>
In-Reply-To: <348231@nixpkgs.nixlore.dev>
References: <348231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348231/commits/9e32b4bf17ca63ce82ca336f39ad4277282a6fb7
X-GitHub-Login: fndov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/nix/nixedit/default.nix | 58 ++++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/tools/nix/nixedit/default.nix

diff --git a/pkgs/tools/nix/nixedit/default.nix b/pkgs/tools/nix/nixedit/default.nix
new file mode 100644
index 000000000000..08f7edd9837a
--- /dev/null
+++ b/pkgs/tools/nix/nixedit/default.nix
@@ -0,0 +1,58 @@
+{ pkgs ? import <nixpkgs> { } }:
+
+pkgs.stdenv.mkDerivation {
+  pname = "nixedit";
+  version = "1.0.0";
+
+  src = pkgs.fetchFromGitHub {
+    owner = "fndov";
+    repo = "nixedit";
+    rev = "main";
+    sha256 = "1hmda40xcqdb5akbbafyhhkhnarn677fjvd264ki5pbz71lmlbfl";
+  };
+
+  nativeBuildInputs = [
+    pkgs.makeWrapper
+  ];
+
+  buildInputs = [
+    pkgs.bash
+    pkgs.fzf
+    pkgs.jq
+    pkgs.micro
+    pkgs.git
+    pkgs.nix-tree
+    pkgs.coreutils
+  ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+
+    # Copy the scripts
+    cp src/nixedit.sh $out/bin/nixedit
+
+    # Ensure they are executable
+    chmod +x $out/bin/nixedit
+
+    # Wrap nixedit to include the necessary dependencies in PATH
+    wrapProgram $out/bin/nixedit --prefix PATH : \
+      "${pkgs.bash}/bin:${pkgs.coreutils}/bin:${pkgs.nix-tree}/bin:${pkgs.jq}/bin:${pkgs.micro}/bin:${pkgs.git}/bin"
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    if ! uname -a | grep "NixOS" > /dev/null; then
+      echo "This package can only be installed on NixOS."
+      exit 1
+    fi
+
+    $out/bin/nixedit --help 
+  '';
+
+  meta = with pkgs.lib; {
+    homepage = "https://github.com/fndov/nixedit";
+    description = "A NixOS Multipurpose CLI/TUI Utility";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ miyu ];
+  };
+}
