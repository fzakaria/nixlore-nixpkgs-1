From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipework: drop
Date: Sat, 12 Dec 2026 04:04:16 +0000
Message-ID: <601158.patch.ed16e01bf297@nixpkgs.nixlore.dev>
In-Reply-To: <601158@nixpkgs.nixlore.dev>
References: <601158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601158/commits/ed16e01bf297acffb76726532e99e59ee2aff03f
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The project is no longer maintained and won't work for cgroups v2:
https://github.com/jpetazzo/pipework/commit/34f48f37c7
---
 pkgs/by-name/pi/pipework/package.nix | 48 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 48 deletions(-)
 delete mode 100644 pkgs/by-name/pi/pipework/package.nix

diff --git a/pkgs/by-name/pi/pipework/package.nix b/pkgs/by-name/pi/pipework/package.nix
deleted file mode 100644
index 5a984e6fa75c..000000000000
--- a/pkgs/by-name/pi/pipework/package.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  makeWrapper,
-  bridge-utils,
-  iproute2,
-  lxc,
-  openvswitch,
-  docker,
-  busybox,
-  dhcpcd,
-}:
-
-stdenv.mkDerivation {
-  pname = "pipework";
-  version = "2017-08-22";
-  src = fetchFromGitHub {
-    owner = "jpetazzo";
-    repo = "pipework";
-    rev = "ae42f1b5fef82b3bc23fe93c95c345e7af65fef3";
-    sha256 = "0c342m0bpq6ranr7dsxk9qi5mg3j5aw9wv85ql8gprdb2pz59qy8";
-  };
-  nativeBuildInputs = [ makeWrapper ];
-  installPhase = ''
-    install -D pipework $out/bin/pipework
-    wrapProgram $out/bin/pipework --prefix PATH : \
-      ${
-        lib.makeBinPath [
-          bridge-utils
-          iproute2
-          lxc
-          openvswitch
-          docker
-          busybox
-          dhcpcd
-        ]
-      };
-  '';
-  meta = {
-    description = "Software-Defined Networking tools for LXC";
-    mainProgram = "pipework";
-    homepage = "https://github.com/jpetazzo/pipework";
-    license = lib.licenses.asl20;
-    platforms = lib.platforms.linux;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 0bf5f0d06879..3a20a359c8e7 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2291,6 +2291,7 @@ mapAliases {
   pingvin-share = throw "'pingvin-share' has been removed as it was broken and archived upstream"; # Added 2025-11-08
   pipecontrol = throw "'pipecontrol' has been removed due to outdated KF5 dependencies."; # Added 2026-05-01
   piper-train = throw "piper-train is now part of the piper package using the `withTrain` override"; # Added 2025-09-03
+  pipework = throw "'pipework' has been removed because it is unmaintained upstream and the packaged version requires cgroup v1"; # Added 2026-12-11
   pkgsx86_64Darwin = throw "pkgsx86_64Darwin has been removed, as support for the platform has been dropped; see https://nixos.org/manual/nixpkgs/unstable/release-notes#x86_64-darwin-26.11"; # Added 2026-06-21
   plandex = throw "plandex has been removed, as it is not maintained anymore"; # Added 2026-05-18
   plandex-server = throw "plandex has been removed, as it is not maintained anymore"; # Added 2026-05-18
