From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] narsil: set updateScript
Date: Thu, 11 Jul 2024 17:11:13 +0000
Message-ID: <326350.patch.504308e42763@nixpkgs.nixlore.dev>
In-Reply-To: <326350@nixpkgs.nixlore.dev>
References: <326350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326350/commits/504308e427630aa14e2fb434f4e135561131b1c7
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/narsil/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/na/narsil/package.nix b/pkgs/by-name/na/narsil/package.nix
index d5214dbfd751..e9f6b84063a3 100644
--- a/pkgs/by-name/na/narsil/package.nix
+++ b/pkgs/by-name/na/narsil/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
+  nix-update-script,
   ncurses,
   enableSdl2 ? true,
   SDL2,
@@ -22,6 +23,8 @@ stdenv.mkDerivation rec {
     hash = "sha256-lVGG4mppsnDmjMFO8YWsLEJEhI3T+QO3z/pCebe0Ai8=";
   };
 
+  passthru.updateScript = nix-update-script { };
+
   nativeBuildInputs = [ autoreconfHook ];
   buildInputs =
     [ ncurses ]
