From: "Dmitry Ivankov" <boltzmannrain@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Update pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
Date: Tue, 12 Nov 2024 15:06:57 +0000
Message-ID: <355451.patch.11fbc2817abf@nixpkgs.nixlore.dev>
In-Reply-To: <355451@nixpkgs.nixlore.dev>
References: <355451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355451/commits/11fbc2817abf17036afffe4e365f4f587b6a54e8
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/bazel/bazel_7/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
index 2c13460dc5e6..a9f23b9ab247 100644
--- a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
@@ -197,8 +197,8 @@ let
       buildPhase = ''
         runHook preBuild
         export HOME=$(mktemp -d)
-        (cd bazel_src; ${bazelForDeps}/bin/bazel --batch --toolchain_resolution_debug --server_javabase=${runJdk} mod deps --curses=no;
-        ${bazelForDeps}/bin/bazel --batch --toolchain_resolution_debug --server_javabase=${runJdk} vendor src:bazel_nojdk \
+        (cd bazel_src; ${bazelForDeps}/bin/bazel --batch --server_javabase=${runJdk} mod deps --curses=no  --toolchain_resolution_debug;
+        ${bazelForDeps}/bin/bazel --batch --server_javabase=${runJdk} vendor  --toolchain_resolution_debug src:bazel_nojdk  \
         --curses=no \
         --vendor_dir ../vendor_dir \
         --verbose_failures \
