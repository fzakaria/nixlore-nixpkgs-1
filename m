From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] editline: apply patch to recognize alt-left & alt-right
Date: Sun, 19 Jan 2025 11:45:00 +0000
Message-ID: <375030.patch.f60c8364e289@nixpkgs.nixlore.dev>
In-Reply-To: <375030@nixpkgs.nixlore.dev>
References: <375030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375030/commits/f60c8364e289f4a7b2ba74a1ba65fbf3d59588dd
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required in the upcoming release of Lix and will benefit the
whole ecosystem of editline dependents.

It's already merged upstream and pending a final release.

Change-Id: I85fcf283494891c28bb05973bacb83030d942a9a
Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 pkgs/by-name/ed/editline/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ed/editline/package.nix b/pkgs/by-name/ed/editline/package.nix
index c8f7558f62f7..fe1bd6a9968d 100644
--- a/pkgs/by-name/ed/editline/package.nix
+++ b/pkgs/by-name/ed/editline/package.nix
@@ -31,6 +31,14 @@ stdenv.mkDerivation rec {
       url = "https://github.com/troglobit/editline/commit/f444a316f5178b8e20fe31e7b2d979e651da077e.patch";
       hash = "sha256-m3jExTkPvE+ZBwHzf/A+ugzzfbLmeWYn726l7Po7f10=";
     })
+
+    # Pending editline new release:
+    #   https://github.com/troglobit/editline/pull/70
+    (fetchpatch {
+      name = "alt-left-and-alt-right.patch";
+      url = "https://github.com/troglobit/editline/commit/fb4d7268de024ed31ad2417f533cc0cbc2cd9b29.patch";
+      hash = "sha256-MDFe24lRDXKxEchACQXvC+Sw4sG0wpzBYdfe6UHa+iY=";
+    })
   ];
 
   configureFlags = [ (lib.enableFeature true "sigstop") ];
