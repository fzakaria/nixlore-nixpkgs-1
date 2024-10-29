From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix perf-linux for distutils that no longer exists
Date: Tue, 29 Oct 2024 15:45:45 +0000
Message-ID: <352132.patch.80749a43373c@nixpkgs.nixlore.dev>
In-Reply-To: <352132@nixpkgs.nixlore.dev>
References: <352132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352132/commits/80749a43373ce980ab2948c290f14868e90280e7
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python 3.12 removed the distutils library. Perf-linux depends on that (at least 5.15.169 does).
---
 pkgs/os-specific/linux/kernel/perf/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/perf/default.nix b/pkgs/os-specific/linux/kernel/perf/default.nix
index 0d639531e840..355e8d56fa8a 100644
--- a/pkgs/os-specific/linux/kernel/perf/default.nix
+++ b/pkgs/os-specific/linux/kernel/perf/default.nix
@@ -143,7 +143,8 @@ stdenv.mkDerivation {
   ++ lib.optional withZstd zstd
   ++ lib.optional withLibcap libcap
   ++ lib.optional (lib.versionAtLeast kernel.version "5.8") libpfm
-  ++ lib.optional (lib.versionAtLeast kernel.version "6.0") python3.pkgs.setuptools;
+  ++ lib.optional (lib.versionAtLeast kernel.version "6.0") python3.pkgs.setuptools
+  ++ lib.optional (lib.versionAtLeast python3.version "3.12") python3.pkgs.distutils; # Python 3.12 no longer includes distutils
 
   env.NIX_CFLAGS_COMPILE = toString [
     "-Wno-error=cpp"
