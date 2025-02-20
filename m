From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] util-linux: don't build lastlog2 on Darwin
Date: Thu, 20 Feb 2025 03:44:04 +0000
Message-ID: <383547.patch.88dd549f57bb@nixpkgs.nixlore.dev>
In-Reply-To: <383547@nixpkgs.nixlore.dev>
References: <383547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383547/commits/88dd549f57bb0dc79c67ee11948904bfc48ca750
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't build, and it uses PAM, which doesn't work properly on Darwin to begin with.
---
 pkgs/by-name/ut/util-linux/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ut/util-linux/package.nix b/pkgs/by-name/ut/util-linux/package.nix
index 47975dc5c38d..5917e2909be5 100644
--- a/pkgs/by-name/ut/util-linux/package.nix
+++ b/pkgs/by-name/ut/util-linux/package.nix
@@ -101,6 +101,10 @@ stdenv.mkDerivation rec {
       "--disable-nls"
       "--disable-ipcrm"
       "--disable-ipcs"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # Doesn't build on Darwin, also doesn't really make sense on Darwin
+      "--disable-liblastlog2"
     ];
 
   makeFlags = [
