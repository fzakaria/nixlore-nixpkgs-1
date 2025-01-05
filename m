From: "Ken Matsui" <26405363+ken-matsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cabinpkg: 0.10.1 -> 0.11.0, renamed from poac
Date: Sun, 05 Jan 2025 02:23:46 +0000
Message-ID: <371042.patch.7e1cdfdf9a7c@nixpkgs.nixlore.dev>
In-Reply-To: <371042@nixpkgs.nixlore.dev>
References: <371042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371042/commits/7e1cdfdf9a7c2f447f72dd0bd1bb78710b582fd4
X-GitHub-Login: ken-matsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2505.section.md   |  2 +
 pkgs/by-name/ca/cabinpkg/package.nix          | 77 +++++++++++++++++++
 pkgs/by-name/po/poac/package.nix              | 73 ------------------
 pkgs/top-level/aliases.nix                    |  1 +
 4 files changed, 80 insertions(+), 73 deletions(-)
 create mode 100644 pkgs/by-name/ca/cabinpkg/package.nix
 delete mode 100644 pkgs/by-name/po/poac/package.nix

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 0295deffc3d0..5fc6efe28d89 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -163,6 +163,8 @@
 
 - `minetest` has been renamed to `luanti` to match the upstream name change but aliases have been added. The new name hasn't resulted in many changes as of yet but older references to minetest should be sunset. See the [new name announcement](https://blog.minetest.net/2024/10/13/Introducing-Our-New-Name/) for more details.
 
+- `poac` has been renamed to `cabinpkg` to match the upstream name change but an alias has been added. See the [new name announcement](https://github.com/orgs/cabinpkg/discussions/1052) for more details.
+
 - `racket_7_9` has been removed, as it is insecure. It is recommended to use Racket 8 instead.
 
 - `rofi` has been updated from 1.7.5 to 1.7.6 which introduces some breaking changes to binary plugins, and also contains a lot of new features and bug fixes. This is highlighted because the patch version bump does not indicate the volume of changes by itself. See the [upstream release notes](https://github.com/davatorium/rofi/releases/tag/1.7.6) for the full list of changes.
diff --git a/pkgs/by-name/ca/cabinpkg/package.nix b/pkgs/by-name/ca/cabinpkg/package.nix
new file mode 100644
index 000000000000..7829fb65ccf0
--- /dev/null
+++ b/pkgs/by-name/ca/cabinpkg/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  tbb_2021_11,
+  libgit2,
+  curl,
+  fmt,
+  nlohmann_json,
+  pkg-config,
+}:
+
+let
+  toml11 = fetchFromGitHub rec {
+    owner = "ToruNiina";
+    repo = "toml11";
+    version = "4.2.0";
+    tag = "v${version}";
+    sha256 = "sha256-NUuEgTpq86rDcsQnpG0IsSmgLT0cXhd1y32gT57QPAw=";
+  };
+in
+stdenv.mkDerivation rec {
+  pname = "cabinpkg";
+  version = "0.11.0";
+
+  src = fetchFromGitHub {
+    owner = "cabinpkg";
+    repo = "cabin";
+    tag = version;
+    sha256 = "sha256-LIP99Shxu/lOdZ31KVA8RYawZ6dRLtXEGKZs1mUFCus=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    libgit2
+    fmt
+    tbb_2021_11
+    nlohmann_json
+    curl
+  ];
+
+  # Skip git cloning toml11
+  preConfigure = ''
+    substituteInPlace Makefile \
+       --replace-fail "git clone https://github.com/ToruNiina/toml11.git \$@" ":" \
+       --replace-fail "git -C \$@ reset --hard v4.2.0" ":"
+  '';
+
+  preBuild = ''
+    mkdir -p build/DEPS/
+    cp -rf ${toml11} build/DEPS/toml11
+  '';
+
+  makeFlags = [
+    "RELEASE=1"
+    "COMMIT_HASH="
+    "COMMIT_SHORT_HASH="
+    "COMMIT_DATE="
+  ];
+
+  installFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  meta = {
+    broken = (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64);
+    homepage = "https://cabinpkg.com";
+    description = "A package manager and build system for C++";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.qwqawawow ];
+    platforms = lib.platforms.unix;
+    mainProgram = "cabin";
+  };
+}
diff --git a/pkgs/by-name/po/poac/package.nix b/pkgs/by-name/po/poac/package.nix
deleted file mode 100644
index cbbab08da4f3..000000000000
--- a/pkgs/by-name/po/poac/package.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  tbb_2021_11,
-  libgit2,
-  curl,
-  fmt,
-  nlohmann_json,
-  pkg-config,
-}:
-
-let
-  toml11 = fetchFromGitHub rec {
-    owner = "ToruNiina";
-    repo = "toml11";
-    version = "4.2.0";
-    rev = "refs/tags/v${version}";
-    sha256 = "sha256-NUuEgTpq86rDcsQnpG0IsSmgLT0cXhd1y32gT57QPAw=";
-  };
-in
-stdenv.mkDerivation rec {
-  pname = "poac";
-  version = "0.10.1";
-
-  src = fetchFromGitHub {
-    owner = "poac-dev";
-    repo = pname;
-    rev = "refs/tags/${version}";
-    sha256 = "sha256-uUVNM70HNJwrr38KB+44fNvLpWihoKyDpRj7d7kbo7k=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  buildInputs = [
-    libgit2
-    fmt
-    tbb_2021_11
-    nlohmann_json
-    curl
-  ];
-
-  preConfigure = ''
-    #Skip git clone toml11
-    substituteInPlace Makefile \
-       --replace-fail "git clone" "\#git clone"
-    substituteInPlace Makefile \
-       --replace-fail "git -C" "\#git -c"
-  '';
-
-  preBuild = ''
-    mkdir -p build-out/DEPS/
-    cp -rf ${toml11} build-out/DEPS/toml11
-  '';
-
-  makeFlags = [ "RELEASE=1" ];
-
-  installFlags = [ "PREFIX=${placeholder "out"}" ];
-
-  meta = {
-    broken = (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64);
-    homepage = "https://poac.dev";
-    description = "A package manager and build system for C++";
-    license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.qwqawawow ];
-    platforms = lib.platforms.unix;
-    mainProgram = "poac";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 54241af965dd..5f914c380d04 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1052,6 +1052,7 @@ mapAliases {
   playwright = lib.warnOnInstantiate "'playwright' will reference playwright-driver in 25.05. Reference 'python3Packages.playwright' for the python test launcher" (python3Packages.toPythonApplication python3Packages.playwright); # Added 2024-10-04
   pleroma-otp = throw "'pleroma-otp' has been renamed to/replaced by 'pleroma'"; # Converted to throw 2024-10-17
   pltScheme = racket; # just to be sure
+  poac = cabinpkg; # Added 2025-01-22
   poretools = throw "poretools has been removed from nixpkgs, as it was broken and unmaintained"; # Added 2024-06-03
   powerdns = pdns; # Added 2022-03-28
 
