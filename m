From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpu-go: init at 0-unstable-2024-10-17
Date: Tue, 29 Oct 2024 16:11:02 +0000
Message-ID: <352136.patch.988ae4c6b825@nixpkgs.nixlore.dev>
In-Reply-To: <352136@nixpkgs.nixlore.dev>
References: <352136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352136/commits/988ae4c6b82574b11a2bd845aceae1698a833b2c
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cpu-go/package.nix | 40 ++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/cp/cpu-go/package.nix

diff --git a/pkgs/by-name/cp/cpu-go/package.nix b/pkgs/by-name/cp/cpu-go/package.nix
new file mode 100644
index 000000000000..d603b84456c3
--- /dev/null
+++ b/pkgs/by-name/cp/cpu-go/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  stdenv,
+  mdnsSupport ? stdenv.hostPlatform.isLinux,
+  buildCpud ? stdenv.hostPlatform.isLinux,
+}:
+
+buildGoModule {
+  pname = "cpu-go";
+  version = "0-unstable-2024-10-17";
+
+  src = fetchFromGitHub {
+    owner = "u-root";
+    repo = "cpu";
+    rev = "54ca8c104060501ddc02ab5e3fc787d58feba1d8";
+    hash = "sha256-+SQLxq7XKj2F81LrDpzs8c0VzTHdYg/fnVGlB75op3g=";
+  };
+
+  vendorHash = "sha256-0NBuVyyJG71jeghIohTuy9zi/qhDLqJa+jrPjR0C5co=";
+
+  # Requires binding network port
+  checkFlags = [ "-skip=^TestDnsSdStart$" ];
+
+  tags = lib.optionals mdnsSupport [ "mDNS" ];
+
+  # cpud is incomplete on platforms other than linux and cannot build
+  # There is a PR in progress: https://github.com/u-root/cpu/pull/281
+  excludedPackages = lib.optionals (!buildCpud) [ "cmds/cpud" ];
+
+  meta = {
+    description = "Implementation the Plan 9 cpu command in Go";
+    homepage = "https://github.com/u-root/cpu";
+    license = lib.licenses.bsd3;
+    mainProgram = "cpu";
+    maintainers = with lib.maintainers; [ aleksana ];
+    platforms = lib.platforms.unix;
+  };
+}
