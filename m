From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd: set dontCheckForBrokenSymlinks
Date: Thu, 23 Jan 2025 20:53:10 +0000
Message-ID: <376218.patch.d273f420f86c@nixpkgs.nixlore.dev>
In-Reply-To: <376218@nixpkgs.nixlore.dev>
References: <376218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376218/commits/d273f420f86c0bb61a013e743b48b4694f90f5cc
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/systemd/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 59ecbb865ef9..f9fd84c77df0 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -774,6 +774,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = false; # fails a bunch of tests
 
+  # NOTE: There is a broken (from within the Nix sandbox) symlink installed in the output which points to
+  # /etc/environment. This is a compatibility shim, so we do not remove it. Instead, we disable the check
+  # for broken symlinks.
+  # For more, see https://www.freedesktop.org/software/systemd/man/latest/environment.d.html#Description.
+  dontCheckForBrokenSymlinks = true;
+
   # trigger the test -n "$DESTDIR" || mutate in upstreams build system
   preInstall = ''
     export DESTDIR=/
