From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] liquidwar5: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:02:39 +0000
Message-ID: <600992.patch.13cce9ba5a47@nixpkgs.nixlore.dev>
In-Reply-To: <600992@nixpkgs.nixlore.dev>
References: <600992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600992/commits/13cce9ba5a47a0cae826c14e15d53a3c1bcc82fe
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liquidwar5/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/liquidwar5/package.nix b/pkgs/by-name/li/liquidwar5/package.nix
index 470fdaa4ffb9..a8acc4d46577 100644
--- a/pkgs/by-name/li/liquidwar5/package.nix
+++ b/pkgs/by-name/li/liquidwar5/package.nix
@@ -12,6 +12,13 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-JF2AZuzDiCm9EQ8AiQ6230TgmMgML7yJpG80BFqsQ/c=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    allegro # allegro-config and dat
+  ];
+
   buildInputs = [ allegro ];
 
   configureFlags = lib.optional stdenv.hostPlatform.isx86_64 "--disable-asm";
