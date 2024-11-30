From: "Peter Waller" <p@pwaller.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsync: skip runtime ipv6 configure check
Date: Sat, 30 Nov 2024 12:57:42 +0000
Message-ID: <360414.patch.3c9e32e9a5de@nixpkgs.nixlore.dev>
In-Reply-To: <360414@nixpkgs.nixlore.dev>
References: <360414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360414/commits/3c9e32e9a5de0cd9c79fb5da35b7b2952e9c6862
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rsync does a runtime check for ipv6 availability unless explicitly
enabled/disabled, leading to a diverged build between machines if one
machine has `ipv6.disable=1` kernel commandline on linux.

Skip the check by always enabling it.

Ref: RsyncProject/rsync#675
Fix: #360152
Signed-off-by: Peter Waller <p@pwaller.net>
---
 pkgs/applications/networking/sync/rsync/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/sync/rsync/default.nix b/pkgs/applications/networking/sync/rsync/default.nix
index 32236f36a9b9..05a336cbc8d7 100644
--- a/pkgs/applications/networking/sync/rsync/default.nix
+++ b/pkgs/applications/networking/sync/rsync/default.nix
@@ -48,6 +48,7 @@ stdenv.mkDerivation rec {
     (lib.enableFeature enableOpenSSL "openssl")
     (lib.enableFeature enableXXHash "xxhash")
     (lib.enableFeature enableZstd "zstd")
+    (lib.enableFeature true "ipv6")
     "--with-nobody-group=nogroup"
 
     # disable the included zlib explicitly as it otherwise still compiles and
