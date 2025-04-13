From: "Rachel Powers" <508861+Ryex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] doxide: init at version 0.9.0
Date: Sun, 13 Apr 2025 22:54:09 +0000
Message-ID: <398458.patch.8136edaec22e@nixpkgs.nixlore.dev>
In-Reply-To: <398458@nixpkgs.nixlore.dev>
References: <398458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398458/commits/8136edaec22efcacfccb533310cf26676229f370
X-GitHub-Login: Ryex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

C++ documentation generation tool using markdown
---
 pkgs/by-name/do/doxide/package.nix | 91 ++++++++++++++++++++++++++++++
 1 file changed, 91 insertions(+)
 create mode 100644 pkgs/by-name/do/doxide/package.nix

diff --git a/pkgs/by-name/do/doxide/package.nix b/pkgs/by-name/do/doxide/package.nix
new file mode 100644
index 000000000000..de482df70f60
--- /dev/null
+++ b/pkgs/by-name/do/doxide/package.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  libyaml,
+  icu,
+}:
+
+let
+  cli11 = fetchFromGitHub {
+    owner = "CLIUtils";
+    repo = "CLI11";
+    rev = "291c58789c031208f08f4f261a858b5b7083e8e2";
+    hash = "sha256-x3/kBlf5LdzkTO4NYOKanZBfcU4oK+fJw9L7cf88LsY=";
+  };
+  glob = fetchFromGitHub {
+    owner = "p-ranav";
+    repo = "glob";
+    rev = "8cd16218ae648addf166977d7e41b914768bcb05";
+    hash = "sha256-Zkgjon61Z/mmVa+TGmChfv6cvZNsCrRpqr2IDFztSFw=";
+  };
+  tree_sitter = fetchFromGitHub {
+    owner = "tree-sitter";
+    repo = "tree-sitter";
+    rev = "bdfe32402e85673bbc693216f0a6ef72c98bb665";
+    hash = "sha256-2Pg4D1Pf1Ex6ykXouAJvD1NVfg5CH4rCQcSTAJmYwd4=";
+  };
+  tree_sitter_cpp = fetchFromGitHub {
+    owner = "tree-sitter";
+    repo = "tree-sitter-cpp";
+    rev = "30d2fa385735378388a55917e2910965fce19748";
+    hash = "sha256-O7EVmGvkMCLTzoxNc+Qod6eCTWs6y8DYVpQqw+ziqGo=";
+  };
+  tree_sitter_cuda = fetchFromGitHub {
+    owner = "tree-sitter-grammars";
+    repo = "tree-sitter-cuda";
+    rev = "cbce8aedc6fa35313a4cecd206196011a08a85c4";
+    hash = "sha256-Ini+K3Ez6fXhcwbPHb0T8tbKzIASz86YF8ciSt39Aos=";
+  };
+
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "doxide";
+  version = "0.9.0";
+
+  src = fetchFromGitHub {
+    owner = "lawmurray";
+    repo = "doxide";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-s/kRMbS2j/CXuv6zJlOE+KMJDpem001PsuRtf/DuCkM=";
+  };
+
+  postUnpack = ''
+    mkdir -p contrib
+    rm -rf contrib/glob
+    ln -s ${glob} contrib/glob
+    rm -rf contrib/CLI11
+    ln -s ${cli11} contrib/CLI11
+    rm -rf contrib/tree-sitter
+    ln -s ${tree_sitter} contrib/tree-sitter
+    rm -rf contrib/tree-sitter-cpp
+    ln -s ${tree_sitter_cpp} contrib/tree-sitter-cpp
+    rm -rf contrib/tree-sitter-cuda
+    ln -s ${tree_sitter_cuda} contrib/tree-sitter-cuda
+  '';
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    icu
+    libyaml
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Modern documentation for modern C++";
+    longDescription = ''
+      Doxide is a documentation generator for C++. By generating Markdown,
+      Doxide opens C++ documentation to the whole wide world of static site
+      generation tools and themes.
+    '';
+    homepage = "https://doxide.org";
+    changelog = "https://github.com/lawmurray/doxide/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ryex ];
+    mainProgram = "doxide";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
