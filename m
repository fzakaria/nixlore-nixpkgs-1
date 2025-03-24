From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cosmic-session: install the cosmic dconf profile file
Date: Mon, 24 Mar 2025 08:37:23 +0000
Message-ID: <392654.patch.de7a7ec3183b@nixpkgs.nixlore.dev>
In-Reply-To: <392654@nixpkgs.nixlore.dev>
References: <392654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392654/commits/de7a7ec3183b0644e75ea45c6456b93c30696836
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While the dconf profile was specified, the profile file itself was not
copied to the derivation's `out` output. Ideally, the Justfile in the
source repository should have handled this but it doesn't. So, instead
of patching the Justfile, install the dconf profile file manually in the
`postInstall` phase.

Also exit with a non-zero exit code in case the Justfile is updated and
the manual install is no longer necessary, so that the maintainer(s) can
remove it from the `postInstall` phase.
---
 pkgs/by-name/co/cosmic-session/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/co/cosmic-session/package.nix b/pkgs/by-name/co/cosmic-session/package.nix
index 92f8bc2b56e4..8abee7818643 100644
--- a/pkgs/by-name/co/cosmic-session/package.nix
+++ b/pkgs/by-name/co/cosmic-session/package.nix
@@ -49,6 +49,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   env.XDP_COSMIC = "${xdg-desktop-portal-cosmic}/libexec/xdg-desktop-portal-cosmic";
 
+  postInstall = ''
+    dconf_profile_dst=$out/etc/dconf/profile/cosmic
+    if [ ! -f $dconf_profile_dst ]; then
+        install -Dm0644 data/dconf/profile/cosmic $dconf_profile_dst
+    else
+        # future proofing
+        echo 'The Justfile is now correctly installing the dconf profile.'
+        echo 'Please remove the dconf profile from the `postInstall` phase.'
+        exit 1
+    fi
+  '';
+
   passthru.providedSessions = [ "cosmic" ];
 
   meta = {
