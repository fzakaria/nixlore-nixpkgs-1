From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] stract: add update script
Date: Thu, 23 Jan 2025 15:50:49 +0000
Message-ID: <376162.patch.f25639740f54@nixpkgs.nixlore.dev>
In-Reply-To: <376162@nixpkgs.nixlore.dev>
References: <376162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376162/commits/f25639740f54d951401390e095efa1845b97d1eb
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stract/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/st/stract/package.nix b/pkgs/by-name/st/stract/package.nix
index d5d583f98f3e..fac825fe52cb 100644
--- a/pkgs/by-name/st/stract/package.nix
+++ b/pkgs/by-name/st/stract/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  unstableGitUpdater,
   fetchurl,
   rustPlatform,
   pkg-config,
@@ -58,6 +59,8 @@ rustPlatform.buildRustPackage {
     rm -rf target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/build/
   '';
 
+  passthru.updateScript = unstableGitUpdater { };
+
   meta = {
     description = "Open source web search engine hosted at stract.com targeted towards tinkerers and developers.";
     homepage = "https://github.com/StractOrg/stract";
