From: "Yang, Bo" <yang-bo@yang-bo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix: add sscg to dependencies and build inputs for cockpit
Date: Sun, 11 May 2025 22:44:31 +0000
Message-ID: <406288.patch.73c8c68a350a@nixpkgs.nixlore.dev>
In-Reply-To: <406288@nixpkgs.nixlore.dev>
References: <406288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406288/commits/73c8c68a350aea9eef7686ef54fc860d50b2ea2b
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cockpit/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/cockpit/package.nix b/pkgs/by-name/co/cockpit/package.nix
index b9f696dc1eb6..30777342646c 100644
--- a/pkgs/by-name/co/cockpit/package.nix
+++ b/pkgs/by-name/co/cockpit/package.nix
@@ -32,6 +32,7 @@
   pkg-config,
   polkit,
   python3Packages,
+  sscg,
   systemd,
   udev,
   xmlto,
@@ -167,6 +168,7 @@ stdenv.mkDerivation (finalAttrs: {
       --prefix PATH : ${
         lib.makeBinPath [
           coreutils
+          sscg
           openssl
         ]
       } \
