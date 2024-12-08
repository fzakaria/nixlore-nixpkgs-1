From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] k9s: Fix check on darwin with CGO_ENABLED=0
Date: Sun, 08 Dec 2024 03:36:22 +0000
Message-ID: <363041.patch.9ab680edd729@nixpkgs.nixlore.dev>
In-Reply-To: <363041@nixpkgs.nixlore.dev>
References: <363041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363041/commits/9ab680edd729c6ea46342b416e1f9fd89f01015c
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This flag is disabled in compiler by default since go 1.20
https://github.com/golang/website/blob/ed80a58848789c5fd82f52a279dbc22e110989a9/_content/doc/go1.20.md?plain=1#L180-L218

And k9s official is testing and releasing under CGO_ENABLED=0
https://github.com/derailed/k9s/blob/v0.32.7/.github/workflows/test.yml#L28
https://github.com/derailed/k9s/blob/v0.32.7/.goreleaser.yml#L13-L14

But nixpkgs use different value for the default
https://github.com/NixOS/nixpkgs/blob/3dff76a8eed239feaca184bc91a63ac083e54cb7/doc/languages-frameworks/go.section.md?plain=1#L179-L202

Also reverting netcgo with this change
https://go.dev/cl/446178
https://go.dev/cl/448020
https://github.com/derailed/k9s/issues/780
bffee014a141b8dca216d2b1c6def9be04977739
https://github.com/derailed/k9s/blob/v0.32.7/Makefile#L3
---
 pkgs/by-name/k9/k9s/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/k9/k9s/package.nix b/pkgs/by-name/k9/k9s/package.nix
index 79898bbab638..d25c73b4d39b 100644
--- a/pkgs/by-name/k9/k9s/package.nix
+++ b/pkgs/by-name/k9/k9s/package.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, buildGoModule, fetchFromGitHub, installShellFiles, testers, nix-update-script, k9s }:
+{ lib, buildGoModule, fetchFromGitHub, installShellFiles, testers, nix-update-script, k9s }:
 
 buildGoModule rec {
   pname = "k9s";
@@ -19,14 +19,12 @@ buildGoModule rec {
     "-X github.com/derailed/k9s/cmd.date=1970-01-01T00:00:00Z"
   ];
 
-  tags = [ "netcgo" ];
-
   proxyVendor = true;
 
   vendorHash = "sha256-ENn2BpGFEpiTNZbnNVt4hv4R6NTT3GivFd3rTy3xEH8=";
 
-  # TODO investigate why some config tests are failing
-  doCheck = !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64);
+  CGO_ENABLED = 0;
+
   # Required to workaround test check error:
   preCheck = "export HOME=$(mktemp -d)";
   # For arch != x86
