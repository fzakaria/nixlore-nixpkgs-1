From: "Peter Tri Ho" <mail@petertriho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] superhtml: init at 0.5.0
Date: Mon, 23 Sep 2024 05:21:22 +0000
Message-ID: <343878.patch.65dfda6a351c@nixpkgs.nixlore.dev>
In-Reply-To: <343878@nixpkgs.nixlore.dev>
References: <343878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343878/commits/65dfda6a351c836541f3fa01f88d3a261e6ec619
X-GitHub-Login: petertriho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/superhtml/deps.nix    | 61 +++++++++++++++++++++++++++
 pkgs/by-name/su/superhtml/package.nix | 35 +++++++++++++++
 2 files changed, 96 insertions(+)
 create mode 100644 pkgs/by-name/su/superhtml/deps.nix
 create mode 100644 pkgs/by-name/su/superhtml/package.nix

diff --git a/pkgs/by-name/su/superhtml/deps.nix b/pkgs/by-name/su/superhtml/deps.nix
new file mode 100644
index 000000000000..c85582239480
--- /dev/null
+++ b/pkgs/by-name/su/superhtml/deps.nix
@@ -0,0 +1,61 @@
+{
+  linkFarm,
+  fetchzip,
+  fetchgit,
+}:
+linkFarm "zig-packages" [
+  {
+    name = "1220b9ce6dc0e1fbcd9e7b406ab164344f81774351495f860a90729187c3c058ef4f";
+    path = fetchgit {
+      url = "https://github.com/kristoff-it/zig-lsp-kit";
+      rev = "b4bf61d7fbf9cf7cfdb6f01b211947d2de3e42fd";
+      hash = "sha256-6mlnPTLBXZQwWXstV+h1PAKtMq8RGcJM2dRJ8NqqqtU=";
+    };
+  }
+  {
+    name = "1220102cb2c669d82184fb1dc5380193d37d68b54e8d75b76b2d155b9af7d7e2e76d";
+    path = fetchzip {
+      url = "https://github.com/ziglibs/diffz/archive/ef45c00d655e5e40faf35afbbde81a1fa5ed7ffb.tar.gz";
+      hash = "sha256-5/3W0Xt9RjsvCb8Q4cdaM8dkJP7CdFro14JJLCuqASo=";
+    };
+  }
+  {
+    name = "12209cde192558f8b3dc098ac2330fc2a14fdd211c5433afd33085af75caa9183147";
+    path = fetchgit {
+      url = "https://github.com/ziglibs/known-folders.git";
+      rev = "0ad514dcfb7525e32ae349b9acc0a53976f3a9fa";
+      hash = "sha256-X+XkFj56MkYxxN9LUisjnkfCxUfnbkzBWHy9pwg5M+g=";
+    };
+  }
+  {
+    name = "122014e78d7c69d93595993b3231f3141368e22634b332b0b91a2fb73a8570f147a5";
+    path = fetchgit {
+      url = "https://github.com/kristoff-it/scripty";
+      rev = "df8c11380f9e9bec34809f2242fb116d27cf39d6";
+      hash = "sha256-qVm8pIfT1mHL1zanqYdFm/6AVH8poXKqLtz4+2j+F/A=";
+    };
+  }
+  {
+    name = "1220f2d8402bb7bbc4786b9c0aad73910929ea209cbd3b063842371d68abfed33c1e";
+    path = fetchgit {
+      url = "https://github.com/kristoff-it/zig-afl-kit";
+      rev = "f003bfe714f2964c90939fdc940d5993190a66ec";
+      hash = "sha256-tJ6Ln1SY4WjFZXUWQmgggsUfkd59QgmIpgdInMuv4PI=";
+    };
+  }
+  {
+    name = "1220010a1edd8631b2644476517024992f8e57f453bdb68668720bb590d168faf7c8";
+    path = fetchgit {
+      url = "https://github.com/allyourcodebase/AFLplusplus";
+      rev = "032984eabf5a35af386a3d0e542df7686da339c1";
+      hash = "sha256-KB3QnKAQQ+5CKvJVrhMveMGpF3NTrlwpIyLHVIB96hs=";
+    };
+  }
+  {
+    name = "12200966011c3dd6979d6aa88fe23061fdc6da1f584a6fb1f7682053a0b01e409dbc";
+    path = fetchzip {
+      url = "https://github.com/AFLplusplus/AFLplusplus/archive/v4.21c.tar.gz";
+      hash = "sha256-DKwPRxSO+JEJYWLldnfrAYqzwqukNzrbo4R5FzJqzzg=";
+    };
+  }
+]
diff --git a/pkgs/by-name/su/superhtml/package.nix b/pkgs/by-name/su/superhtml/package.nix
new file mode 100644
index 000000000000..e12dfd5fbbd6
--- /dev/null
+++ b/pkgs/by-name/su/superhtml/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  callPackage,
+  fetchFromGitHub,
+  stdenv,
+  zig,
+}:
+stdenv.mkDerivation rec {
+  pname = "superhtml";
+  version = "0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "kristoff-it";
+    repo = "superhtml";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-E4IVDYps6K+SdemkfwtTjOE+Rdu8m4Itfd3Kv0XO7qk=";
+  };
+
+  nativeBuildInputs = [
+    zig.hook
+  ];
+
+  postPatch = ''
+    ln -s ${callPackage ./deps.nix { }} $ZIG_GLOBAL_CACHE_DIR/p
+  '';
+
+  meta = with lib; {
+    description = "HTML Language Server and Templating Language Library";
+    homepage = "https://github.com/kristoff-it/superhtml";
+    license = licenses.mit;
+    mainProgram = "superhtml";
+    maintainers = with maintainers; [ petertriho ];
+    platforms = platforms.unix;
+  };
+}
