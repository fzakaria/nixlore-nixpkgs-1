From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/15] xen: ensure xsm-policy is being built when FLASK is enabled
Date: Sun, 11 Aug 2024 17:00:02 +0000
Message-ID: <333948.patch.59f88cc37ab1@nixpkgs.nixlore.dev>
In-Reply-To: <333948@nixpkgs.nixlore.dev>
References: <333948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333948/commits/59f88cc37ab13246a21b00a18b709fa16c58754f
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Flask is disabled by default, but this will save someone an
overrideAttrs overlay if they're using FLASK.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/applications/virtualization/xen/generic/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/xen/generic/default.nix b/pkgs/applications/virtualization/xen/generic/default.nix
index a59c2f5aea06..32b9c5406046 100644
--- a/pkgs/applications/virtualization/xen/generic/default.nix
+++ b/pkgs/applications/virtualization/xen/generic/default.nix
@@ -342,7 +342,9 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.lists.optional withInternalOVMF "--enable-ovmf"
 
     ++ lib.lists.optional withIPXE "--with-system-ipxe=${ipxe}"
-    ++ lib.lists.optional withInternalIPXE "--enable-ipxe";
+    ++ lib.lists.optional withInternalIPXE "--enable-ipxe"
+
+    ++ lib.lists.optional withFlask "--enable-xsmpolicy";
 
   makeFlags =
     [
