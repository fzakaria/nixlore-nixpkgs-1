From: "Dmitry Ivankov" <boltzmannrain@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
Date: Tue, 12 Nov 2024 15:06:58 +0000
Message-ID: <355451.patch.33125979f6b9@nixpkgs.nixlore.dev>
In-Reply-To: <355451@nixpkgs.nixlore.dev>
References: <355451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355451/commits/33125979f6b90120d277bef8af92829962018de4
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/bazel/bazel_7/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
index a9f23b9ab247..453f2ae94c49 100644
--- a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
@@ -197,7 +197,7 @@ let
       buildPhase = ''
         runHook preBuild
         export HOME=$(mktemp -d)
-        (cd bazel_src; ${bazelForDeps}/bin/bazel --batch --server_javabase=${runJdk} mod deps --curses=no  --toolchain_resolution_debug;
+        (cd bazel_src; ${bazelForDeps}/bin/bazel --batch --server_javabase=${runJdk} mod deps --curses=no;
         ${bazelForDeps}/bin/bazel --batch --server_javabase=${runJdk} vendor  --toolchain_resolution_debug src:bazel_nojdk  \
         --curses=no \
         --vendor_dir ../vendor_dir \
