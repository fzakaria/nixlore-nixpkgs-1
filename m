From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] material-icons: skip unwanted phases
Date: Thu, 01 Feb 2024 06:33:32 +0000
Message-ID: <285460.patch.e36c7a9a989b@nixpkgs.nixlore.dev>
In-Reply-To: <285460@nixpkgs.nixlore.dev>
References: <285460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285460/commits/e36c7a9a989b2f32316aef20dd1a5b8dd01e9aa6
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/material-icons/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/data/fonts/material-icons/default.nix b/pkgs/data/fonts/material-icons/default.nix
index f8dcde02ed2e..bc5ce3c82ff3 100644
--- a/pkgs/data/fonts/material-icons/default.nix
+++ b/pkgs/data/fonts/material-icons/default.nix
@@ -11,6 +11,9 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-wX7UejIYUxXOnrH2WZYku9ljv4ZAlvgk8EEJJHOCCjE=";
   };
 
+  dontConfigure = true;
+  dontBuild = true;
+
   installPhase = ''
     runHook preInstall
 
