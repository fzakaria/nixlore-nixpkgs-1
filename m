From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dict: fix build on darwin
Date: Thu, 30 May 2024 09:43:38 +0000
Message-ID: <315848.patch.561bb69e3299@nixpkgs.nixlore.dev>
In-Reply-To: <315848@nixpkgs.nixlore.dev>
References: <315848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315848/commits/561bb69e3299925bfdc6404483ff4a1b7236a1c9
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/dict/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/dict/default.nix b/pkgs/servers/dict/default.nix
index ea7cb80b8fc0..a85b6f8b88c5 100644
--- a/pkgs/servers/dict/default.nix
+++ b/pkgs/servers/dict/default.nix
@@ -23,6 +23,10 @@ stdenv.mkDerivation rec {
     "--sysconfdir=/etc"
   ];
 
+  env.NIX_CFLAGS_COMPILE = toString (lib.optionals stdenv.cc.isClang [
+    "-Wno-error=implicit-function-declaration"
+  ]);
+
   postInstall = ''
     install -Dm444 -t $out/share/doc/${pname} NEWS README
   '';
