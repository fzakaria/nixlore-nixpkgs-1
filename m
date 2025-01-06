From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dotnet: add VB console tests
Date: Mon, 06 Jan 2025 01:06:40 +0000
Message-ID: <371313.patch.7ba1acfdb593@nixpkgs.nixlore.dev>
In-Reply-To: <371313@nixpkgs.nixlore.dev>
References: <371313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371313/commits/7ba1acfdb593505c98bf7eca63496cd777c0e2af
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3cc71777af4917899605469927dd2d8a476f08a5)
---
 pkgs/development/compilers/dotnet/wrapper.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/dotnet/wrapper.nix b/pkgs/development/compilers/dotnet/wrapper.nix
index add81d1087c5..0c97ea6af39b 100644
--- a/pkgs/development/compilers/dotnet/wrapper.nix
+++ b/pkgs/development/compilers/dotnet/wrapper.nix
@@ -288,6 +288,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
           # yes, older SDKs omit the comma
           cs = mkConsoleTests "C#" "cs" "Hello,?\\ World!";
           fs = mkConsoleTests "F#" "fs" "Hello\\ from\\ F#";
+          vb = mkConsoleTests "VB" "vb" "Hello,?\\ World!";
         };
 
         web = lib.recurseIntoAttrs {
