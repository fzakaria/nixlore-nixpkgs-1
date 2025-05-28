From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] mkDerivation: Add comment about version override check
Date: Wed, 28 May 2025 15:09:36 +0000
Message-ID: <411760.patch.1af65a4adcae@nixpkgs.nixlore.dev>
In-Reply-To: <411760@nixpkgs.nixlore.dev>
References: <411760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411760/commits/1af65a4adcae8091d1fb74202b877b4ed7d0aa27
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 9b7fdddb8683..7bd3301169c9 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -96,6 +96,9 @@ let
                 warnForBadVersionOverride = (
                   thisOverlay ? version
                   && prev ? version
+                  # We could check that the version is actually distinct, but that
+                  # would probably just delay the inevitable, or preserve tech debt.
+                  # && prev.version != thisOverlay.version
                   && !(thisOverlay ? src)
                   && !(thisOverlay.__intentionallyOverridingVersion or false)
                 );
