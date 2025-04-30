From: "Hugo Lageneste" <hugo@testnor.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paco: remove
Date: Wed, 30 Apr 2025 13:04:36 +0000
Message-ID: <403046.patch.08c3edb17f66@nixpkgs.nixlore.dev>
In-Reply-To: <403046@nixpkgs.nixlore.dev>
References: <403046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403046/commits/08c3edb17f661ec141fc7ab199575be12bf41d29
X-GitHub-Login: hugolgst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paco/package.nix | 43 --------------------------------
 pkgs/top-level/aliases.nix       |  1 +
 2 files changed, 1 insertion(+), 43 deletions(-)
 delete mode 100644 pkgs/by-name/pa/paco/package.nix

diff --git a/pkgs/by-name/pa/paco/package.nix b/pkgs/by-name/pa/paco/package.nix
deleted file mode 100644
index 1aee35c2e486..000000000000
--- a/pkgs/by-name/pa/paco/package.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  fetchpatch,
-}:
-
-buildGoModule rec {
-  pname = "paco";
-  version = "1.0";
-
-  src = fetchFromGitHub {
-    owner = "pacolang";
-    repo = "paco";
-    rev = "v${version}";
-    hash = "sha256-sCU7cjmsUTrhf/7Lm3wBPKwk80SAhCfc4lrCBggspw8=";
-  };
-
-  vendorHash = "sha256-J0TKp1df5IWq3Irlzf1lvhWlXnP//MsVqs9M8TtEraw=";
-
-  patches = [
-    # Set correct package path in go.mod
-    (fetchpatch {
-      url = "https://github.com/pacolang/paco/pull/1/commits/886f0407e94418d34c7e062c6857834aea3c99ac.patch";
-      hash = "sha256-HRNJSyWz1OY+kCV+eaRJbaDXkH4n1NaMpFxCuEhocK4=";
-    })
-  ];
-
-  subPackages = [ "." ];
-
-  ldflags = [
-    "-s"
-    "-w"
-  ];
-
-  meta = with lib; {
-    description = "Simple compiled programming language";
-    mainProgram = "paco";
-    homepage = "https://github.com/pacolang/paco";
-    license = licenses.mit;
-    maintainers = with maintainers; [ hugolgst ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1a578c9a45bb..67decb543154 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1331,6 +1331,7 @@ mapAliases {
   passky-desktop = throw "passky-desktop has been removed, as it was unmaintained and blocking the Electron 29 removal."; # Added 2025-02-24
   p2pvc = throw "p2pvc has been removed as it is unmaintained upstream and depends on OpenCV 2"; # Added 2024-08-20
   packet-cli = throw "'packet-cli' has been renamed to/replaced by 'metal-cli'"; # Converted to throw 2024-10-17
+  paco = throw "'paco' has been removed as it has been abandoned"; # Added 2025-04-30
   inherit (perlPackages) pacup;
   panopticon = throw "'panopticon' has been removed because it is unmaintained upstream"; # Added 2025-01-25
   paperoni = throw "paperoni has been removed, because it is unmaintained"; # Added 2024-07-14
