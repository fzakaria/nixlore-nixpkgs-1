From: "Tim Cuthbertson" <tim@gfxmonk.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] musl: add unreleased upstream patch; fixes NixOS#285141
Date: Sat, 10 Feb 2024 01:53:46 +0000
Message-ID: <287631.patch.457efcf7936b@nixpkgs.nixlore.dev>
In-Reply-To: <287631@nixpkgs.nixlore.dev>
References: <287631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287631/commits/457efcf7936bf273e4b483dbe41c650565e58cf6
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/musl/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/musl/default.nix b/pkgs/os-specific/linux/musl/default.nix
index 9f7867065ea8..fcf8b255f572 100644
--- a/pkgs/os-specific/linux/musl/default.nix
+++ b/pkgs/os-specific/linux/musl/default.nix
@@ -77,7 +77,13 @@ stdenv.mkDerivation rec {
       url = "https://git.musl-libc.org/cgit/musl/patch/?id=751bee0ee727e8d8b003c87cff77ac76f1dbecd6";
       sha256 = "sha256-qCw132TCSaZrkISmtDb8Q8ufyt8sAJdwACkvfwuoi/0=";
     })
-  ];
+  ] ++ lib.optional stdenv.isDarwin (
+    # fix issue #285141, installed symlinks are unreadable on darwin. NOTE: Remove for the next release since it has been merged upstream
+    (fetchurl {
+      url = "https://git.musl-libc.org/cgit/musl/patch/?id=2e1bb87af24e3cb053bb3d5f4bb6e2e72f79c44a";
+      sha256 = "sha256-V0qoIDonvFHQSdNfws5UzDoaTMZhjasThdh+Ml3ByI8=";
+    })
+  );
   CFLAGS = [ "-fstack-protector-strong" ]
     ++ lib.optional stdenv.hostPlatform.isPower "-mlong-double-64";
 
