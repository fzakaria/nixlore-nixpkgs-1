From: "Mitchell Pleune" <mitchpleune@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pulseaudio: disable pthread_setaffinity_np test
Date: Sat, 08 Feb 2025 01:23:51 +0000
Message-ID: <380253.patch.18f8faa9a749@nixpkgs.nixlore.dev>
In-Reply-To: <380253@nixpkgs.nixlore.dev>
References: <380253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380253/commits/18f8faa9a7490b0a11efae47705722c14f6b7c02
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails builds in LXC containers where not all cores are enabled, causing
the pthread_setaffinity_np call to return EINVAL
---
 pkgs/servers/pulseaudio/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/pulseaudio/default.nix b/pkgs/servers/pulseaudio/default.nix
index fa3333433ebb..e548337948ab 100644
--- a/pkgs/servers/pulseaudio/default.nix
+++ b/pkgs/servers/pulseaudio/default.nix
@@ -95,6 +95,11 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  postPatch = ''
+    # Fails in LXC containers where not all cores are enabled, where this setaffinity call will return EINVAL
+    sed -i "/fail_unless(pthread_setaffinity_np/d" src/tests/once-test.c
+  '';
+
   outputs = [
     "out"
     "dev"
