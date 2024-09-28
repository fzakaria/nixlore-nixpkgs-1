From: "Lorenzo Manacorda" <lorenzo@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotosocial: build with kvformat tag
Date: Sat, 28 Sep 2024 20:22:10 +0000
Message-ID: <345175.patch.7249b5cc222a@nixpkgs.nixlore.dev>
In-Reply-To: <345175@nixpkgs.nixlore.dev>
References: <345175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345175/commits/7249b5cc222ad856d9335fc9ed1d2abfac19b7ad
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As done by upstream: https://github.com/superseriousbusiness/gotosocial/blob/main/scripts/build.sh#L9

This prints values better, as well as having a tiny performance benefit.
---
 pkgs/servers/gotosocial/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/gotosocial/default.nix b/pkgs/servers/gotosocial/default.nix
index 3f57180795ee..56968f1f7f32 100644
--- a/pkgs/servers/gotosocial/default.nix
+++ b/pkgs/servers/gotosocial/default.nix
@@ -33,6 +33,10 @@ buildGoModule rec {
     "-X main.Version=${version}"
   ];
 
+  tags = [
+    "kvformat"
+  ];
+
   postInstall = ''
     tar xf ${web-assets}
     mkdir -p $out/share/gotosocial
