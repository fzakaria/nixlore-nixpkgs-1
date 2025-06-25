From: "Nikita Krasnov" <nikita.nikita.krasnov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] XML::SAX: fix cross-compilation
Date: Wed, 25 Jun 2025 10:27:55 +0000
Message-ID: <419834.patch.e850369989fb@nixpkgs.nixlore.dev>
In-Reply-To: <419834@nixpkgs.nixlore.dev>
References: <419834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419834/commits/e850369989fb0748b686e49b84e97f9b43dec9d1
X-GitHub-Login: nikableh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
perl -MXML::SAX -e "XML::SAX->add_parser(q(XML::SAX::PurePerl))->save_parsers()"
```

This line is already being executed in Makefile.PL, but it directly
calls Perl binary [1] and thus has to be substituted with a cross
version. Moreover, we now have to use the emulator.

[1] https://metacpan.org/release/GRANTM/XML-SAX-1.02/source/Makefile.PL#L56
---
 pkgs/top-level/perl-packages.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 46f71ff43fa0..fa887e50f3a5 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -38660,8 +38660,9 @@ with self;
       XMLNamespaceSupport
       XMLSAXBase
     ];
-    postInstall = ''
-      perl -MXML::SAX -e "XML::SAX->add_parser(q(XML::SAX::PurePerl))->save_parsers()"
+    postPatch = ''
+      substituteInPlace Makefile.PL \
+        --replace-fail "\$(PERL)" "${lib.getExe buildPackages.perl}"
     '';
     meta = {
       description = "Simple API for XML";
