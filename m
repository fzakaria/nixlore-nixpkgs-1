From: "alfarel" <alfarelcynthesis@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wipe: fix build on x86_64-darwin
Date: Sat, 28 Dec 2024 00:48:09 +0000
Message-ID: <368686.patch.1c0c13464d39@nixpkgs.nixlore.dev>
In-Reply-To: <368686@nixpkgs.nixlore.dev>
References: <368686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368686/commits/1c0c13464d39677124494d35f8f0ee4fbd63eb7d
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wipe/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/wi/wipe/package.nix b/pkgs/by-name/wi/wipe/package.nix
index d37739f691da..3befb5541350 100644
--- a/pkgs/by-name/wi/wipe/package.nix
+++ b/pkgs/by-name/wi/wipe/package.nix
@@ -16,6 +16,10 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ autoreconfHook ];
 
+  # fdatasync is undocumented on darwin with no header file which breaks the build.
+  # use fsync instead.
+  configureFlags = lib.optional stdenv.hostPlatform.isDarwin "ac_cv_func_fdatasync=no";
+
   patches = [ ./fix-install.patch ];
 
   meta = with lib; {
