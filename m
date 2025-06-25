From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] musl: Mark ELFv1 on 64-bit POWER as an unsupported platform
Date: Wed, 25 Jun 2025 16:56:23 +0000
Message-ID: <419970.patch.99a28787f177@nixpkgs.nixlore.dev>
In-Reply-To: <419970@nixpkgs.nixlore.dev>
References: <419970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419970/commits/99a28787f177b818f6feb71e3fa38cd0f9389b5d
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

musl is ELFv2-only.
---
 pkgs/by-name/mu/musl/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/mu/musl/package.nix b/pkgs/by-name/mu/musl/package.nix
index 97a61412aa49..ad216bfa8121 100644
--- a/pkgs/by-name/mu/musl/package.nix
+++ b/pkgs/by-name/mu/musl/package.nix
@@ -190,6 +190,10 @@ stdenv.mkDerivation rec {
       "s390x-linux"
       "x86_64-linux"
     ];
+    badPlatforms = [
+      # On 64-bit POWER, musl is ELFv2-only
+      (lib.recursiveUpdate lib.systems.inspect.patterns.isPower64 lib.systems.inspect.patterns.isAbiElfv1)
+    ];
     maintainers = with lib.maintainers; [
       thoughtpolice
       dtzWill
