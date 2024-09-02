From: "jurraca" <julienu@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nostr-rs-relay: update to build with rust 1.80
Date: Mon, 02 Sep 2024 18:51:51 +0000
Message-ID: <339079.patch.79349b3614e3@nixpkgs.nixlore.dev>
In-Reply-To: <339079@nixpkgs.nixlore.dev>
References: <339079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339079/commits/79349b3614e31f4246ae0b8af68d7567e5ee6191
X-GitHub-Login: jurraca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

version stays at 0.8.13
---
 pkgs/servers/nostr-rs-relay/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/nostr-rs-relay/default.nix b/pkgs/servers/nostr-rs-relay/default.nix
index f52e8ff16e23..db7dd125567c 100644
--- a/pkgs/servers/nostr-rs-relay/default.nix
+++ b/pkgs/servers/nostr-rs-relay/default.nix
@@ -11,15 +11,15 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "nostr-rs-relay";
-  version = "0.8.13";
+  version = "0.8.13-unstable-2024-08-14";
   src = fetchFromGitHub {
     owner = "scsibug";
     repo = "nostr-rs-relay";
-    rev = version;
-    hash = "sha256-YgYi387b1qlGpjupqgGuLx8muHJ1iMx1sH82UW3TsQg=";
+    rev = "5a2189062560709b641bb13bedaca2cd478b4403";
+    hash = "sha256-ZUndTcLGdAODgSsIqajlNdaEYbYWame0vFRBVmRFzKw=";
   };
 
-  cargoHash = "sha256-CwyX8VlzH/y5LZtaMDd/4yWGCZLczc9bW4AqUzQFFKU=";
+  cargoHash = "sha256-+agmlg6tAnEJ5o586fUY7V4fdNScDPKCbaZqt7R3gqg=";
 
   buildInputs = [ openssl.dev ]
     ++ lib.optionals stdenv.isDarwin [
