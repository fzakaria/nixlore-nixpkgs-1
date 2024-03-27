From: "Felix Uhl" <github@mail.felix-uhl.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: export minimum bash version for Nix
Date: Wed, 27 Mar 2024 13:16:44 +0000
Message-ID: <299490.patch.6cc2e997afff@nixpkgs.nixlore.dev>
In-Reply-To: <299490@nixpkgs.nixlore.dev>
References: <299490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299490/commits/6cc2e997afff5b14e73ce71e2ee5c5aa29ace9ac
X-GitHub-Login: iFreilicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relates to https://github.com/NixOS/nix/issues/10263 and #296936

This will help external tools (Nix and direnv for now) perform the same
version check setup.sh is already doing when building.
---
 pkgs/stdenv/generic/setup.sh | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 9c918b12f96e..c9c269d19482 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -4,7 +4,8 @@ __nixpkgs_setup_set_original=$-
 set -eu
 set -o pipefail
 
-if [[ -n "${BASH_VERSINFO-}" && "${BASH_VERSINFO-}" -lt 4 ]]; then
+export NIX_ENV_MIN_BASH_VERSION=4
+if [[ -n "${BASH_VERSINFO-}" && "${BASH_VERSINFO-}" -lt "${NIX_ENV_MIN_BASH_VERSION}" ]]; then
     echo "Detected Bash version that isn't supported by Nixpkgs (${BASH_VERSION})"
     echo "Please install Bash 4 or greater to continue."
     exit 1
