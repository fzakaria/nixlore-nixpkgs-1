From: "Fiona Behrens" <me@kloenk.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tpm2-tss: disable tcti-libtpms on darwin
Date: Mon, 19 May 2025 04:43:58 +0000
Message-ID: <408593.patch.f81d7d1b861c@nixpkgs.nixlore.dev>
In-Reply-To: <408593@nixpkgs.nixlore.dev>
References: <408593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408593/commits/f81d7d1b861c896d1e7e62ee8a2a6f15f9758d19
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the `--disable-tcti-libtpms` config flag if build on darwin.
This was already done in a pr that also introduced darwin support for
tpm2-tss[0] but a earlier one was merged[1]

[0]: https://github.com/NixOS/nixpkgs/pull/370516
[1]: https://github.com/NixOS/nixpkgs/pull/365010

(cherry picked from commit e3c24c24fe2eadbd05fefa65d4d984888589d50f)
---
 pkgs/development/libraries/tpm2-tss/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/tpm2-tss/default.nix b/pkgs/development/libraries/tpm2-tss/default.nix
index b8b68919c807..1aa8f6344f59 100644
--- a/pkgs/development/libraries/tpm2-tss/default.nix
+++ b/pkgs/development/libraries/tpm2-tss/default.nix
@@ -137,6 +137,8 @@ stdenv.mkDerivation rec {
       # uchar.h required
       "--disable-fapi"
       "--disable-policy"
+      # uses fallocate
+      "--disable-tcti-libtpms"
     ];
 
   postInstall = ''
