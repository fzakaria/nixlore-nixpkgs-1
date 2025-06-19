From: "Yang, Bo" <yang-bo@yang-bo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cockpit: add `pkgs.hostname` to the binary path for cockpit package
Date: Thu, 19 Jun 2025 06:57:20 +0000
Message-ID: <418084.patch.c86b778c7af9@nixpkgs.nixlore.dev>
In-Reply-To: <418084@nixpkgs.nixlore.dev>
References: <418084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418084/commits/c86b778c7af9731cfb6e01655d2726a446b626f5
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cockpit/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/cockpit/package.nix b/pkgs/by-name/co/cockpit/package.nix
index a58a3ee4c2be..35414a68510f 100644
--- a/pkgs/by-name/co/cockpit/package.nix
+++ b/pkgs/by-name/co/cockpit/package.nix
@@ -16,6 +16,7 @@
   glib-networking,
   gnused,
   gnutls,
+  hostname,
   iproute2,
   json-glib,
   krb5,
@@ -183,8 +184,9 @@ stdenv.mkDerivation (finalAttrs: {
     wrapProgram $out/share/cockpit/issue/update-issue \
       --prefix PATH : ${
         lib.makeBinPath [
-          iproute2
           gnused
+          hostname
+          iproute2
         ]
       }
 
