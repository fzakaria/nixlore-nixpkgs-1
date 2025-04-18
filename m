From: "Thierry Delafontaine" <thierry@delafontaine.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codechecker: restore the `meta.platforms` attribute
Date: Fri, 18 Apr 2025 09:43:39 +0000
Message-ID: <399695.patch.4e7dffa1321c@nixpkgs.nixlore.dev>
In-Reply-To: <399695@nixpkgs.nixlore.dev>
References: <399695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399695/commits/4e7dffa1321cacc93739f8c7df165d8076f0a1fb
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit reinstates the `meta.platforms` attribute, which was removed
in #395969 to facilitate building on Darwin. Removing this attribute to
enable builds on Darwin was a mistake, and this commit rectifies that
error.
---
 pkgs/by-name/co/codechecker/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/co/codechecker/package.nix b/pkgs/by-name/co/codechecker/package.nix
index c39f58b3a783..110f262805ca 100644
--- a/pkgs/by-name/co/codechecker/package.nix
+++ b/pkgs/by-name/co/codechecker/package.nix
@@ -123,5 +123,6 @@ python3Packages.buildPythonApplication rec {
       felixsinger
     ];
     mainProgram = "CodeChecker";
+    platforms = platforms.darwin ++ platforms.linux;
   };
 }
