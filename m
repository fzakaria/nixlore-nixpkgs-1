From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/74] cpm-cmake: add setup hook enabling CPM_LOCAL_PACKAGES_ONLY
Date: Fri, 30 May 2025 06:59:34 +0000
Message-ID: <412266.patch.b3d9f8f7513f@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/b3d9f8f7513f77bd4d392ab25c709938fba426bf
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CPM.cmake defaults to fetching every CPMAddPackage dependency from the
network, which never works in the Nix sandbox. Any package that already
provides the dependency (via a normal nixpkgs package on
CMAKE_PREFIX_PATH, wired up automatically for buildInputs) should be
found instead of downloaded; anything CPM can't resolve that way should
fail the configure step loudly rather than attempt a network fetch.

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 pkgs/by-name/cp/cpm-cmake/package.nix   | 2 ++
 pkgs/by-name/cp/cpm-cmake/setup-hook.sh | 7 +++++++
 2 files changed, 9 insertions(+)
 create mode 100644 pkgs/by-name/cp/cpm-cmake/setup-hook.sh

diff --git a/pkgs/by-name/cp/cpm-cmake/package.nix b/pkgs/by-name/cp/cpm-cmake/package.nix
index 1b3f036c3643..7b755ee16a86 100644
--- a/pkgs/by-name/cp/cpm-cmake/package.nix
+++ b/pkgs/by-name/cp/cpm-cmake/package.nix
@@ -27,6 +27,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   dontConfigure = true;
   dontBuild = true;
 
+  setupHook = ./setup-hook.sh;
+
   installPhase = ''
     runHook preInstall
 
diff --git a/pkgs/by-name/cp/cpm-cmake/setup-hook.sh b/pkgs/by-name/cp/cpm-cmake/setup-hook.sh
new file mode 100644
index 000000000000..59fe2662e4c9
--- /dev/null
+++ b/pkgs/by-name/cp/cpm-cmake/setup-hook.sh
@@ -0,0 +1,7 @@
+# CPM.cmake defaults to fetching every CPMAddPackage dependency from the
+# network, which never works in the Nix sandbox. Any package that already
+# provides the dependency (via a normal nixpkgs package on CMAKE_PREFIX_PATH,
+# wired up automatically for buildInputs) should be found instead of
+# downloaded; anything CPM can't resolve that way should fail the configure
+# step loudly rather than attempt a network fetch.
+export CPM_LOCAL_PACKAGES_ONLY=1
