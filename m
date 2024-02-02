From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tlmi-auth: enable cross-compliation by correctly classifying dependencies
Date: Fri, 02 Feb 2024 15:57:09 +0000
Message-ID: <285827.patch.52d2e90d4593@nixpkgs.nixlore.dev>
In-Reply-To: <285827@nixpkgs.nixlore.dev>
References: <285827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285827/commits/52d2e90d45930a1bbb68a288e563b17306ad3846
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tlmi-auth/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/tl/tlmi-auth/package.nix b/pkgs/by-name/tl/tlmi-auth/package.nix
index 2cc32c0aea73..8ba738a97100 100644
--- a/pkgs/by-name/tl/tlmi-auth/package.nix
+++ b/pkgs/by-name/tl/tlmi-auth/package.nix
@@ -22,6 +22,9 @@ stdenv.mkDerivation (finalAttrs: {
     meson
     ninja
     pkg-config
+  ];
+
+  buildInputs = [
     openssl
   ];
 
