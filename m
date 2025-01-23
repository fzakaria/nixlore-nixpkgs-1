From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stract: remove
Date: Thu, 23 Jan 2025 11:57:25 +0000
Message-ID: <376086.patch.ebfa9220f750@nixpkgs.nixlore.dev>
In-Reply-To: <376086@nixpkgs.nixlore.dev>
References: <376086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376086/commits/ebfa9220f75099cd0b7d50dd75b9567232c5b33b
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source hash is identical to the one for the slippy package.  As a
result, this package has never built stract, it has built slippy,
something completely different.  Since this hasn't been noticed since
the package was introduced, it's evident that nobody is actually using
this package for stract, so remove it.  We can add a stract package
again later if somebody wants it and packages it correctly.
---
 pkgs/by-name/st/stract/package.nix | 36 ------------------------------
 1 file changed, 36 deletions(-)
 delete mode 100644 pkgs/by-name/st/stract/package.nix

diff --git a/pkgs/by-name/st/stract/package.nix b/pkgs/by-name/st/stract/package.nix
deleted file mode 100644
index ac809562dd9f..000000000000
--- a/pkgs/by-name/st/stract/package.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  rustPlatform,
-  pkg-config,
-  openssl,
-  curl,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "stract";
-  version = "0-unstable-2024-09-14";
-
-  src = fetchFromGitHub {
-    owner = "StractOrg";
-    repo = "stract";
-    rev = "21d28ea86d9ff19ccb4c25b1bdde67e5ec302d79";
-    hash = "sha256-7Uvo5+saxwTMQjfDliyOYC6j6LbpMf/FiONfX38xepI=";
-  };
-
-  cargoHash = "sha256-7Skbeeev/xBAhlcyOsYpDJB9LnZpT66D0Fu1I/jIBso=";
-
-  cargoDepsName = "stract";
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    openssl
-    curl
-  ];
-
-  meta = {
-    description = "Open source web search engine hosted at stract.com targeted towards tinkerers and developers.";
-    homepage = "https://github.com/StractOrg/stract";
-    license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ ailsa-sun ];
-  };
-}
