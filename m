From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] samba: set correct pythondir
Date: Wed, 27 Nov 2024 04:09:01 +0000
Message-ID: <359487.patch.d1f113efe448@nixpkgs.nixlore.dev>
In-Reply-To: <359487@nixpkgs.nixlore.dev>
References: <359487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359487/commits/d1f113efe4488e065e38a71d5ce0ab57fc4f32e2
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d04595402d1ecf7974feaddd206ae9d1bcaabdfc)
---
 pkgs/servers/samba/4.x.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
index 96ef319fc255..2f2a2bca21c1 100644
--- a/pkgs/servers/samba/4.x.nix
+++ b/pkgs/servers/samba/4.x.nix
@@ -161,6 +161,9 @@ stdenv.mkDerivation (finalAttrs: {
     "--sysconfdir=/etc"
     "--localstatedir=/var"
     "--disable-rpath"
+    # otherwise third_party/waf/waflib/Tools/python.py would
+    # get the wrong pythondir from build platform python
+    "--pythondir=${placeholder "out"}/${python.sitePackages}"
     (lib.enableFeature enablePrinting "cups")
   ] ++ optional (!enableDomainController)
     "--without-ad-dc"
