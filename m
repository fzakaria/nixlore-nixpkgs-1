From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] audiothekar: disable parallel building
Date: Thu, 10 Apr 2025 17:34:43 +0000
Message-ID: <397756.patch.569b88b27143@nixpkgs.nixlore.dev>
In-Reply-To: <397756@nixpkgs.nixlore.dev>
References: <397756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397756/commits/569b88b27143ee162cb53cb4a2dd1091915bcc63
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/audiothekar/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/au/audiothekar/package.nix b/pkgs/by-name/au/audiothekar/package.nix
index c39867f7a575..38fdbf9e1110 100644
--- a/pkgs/by-name/au/audiothekar/package.nix
+++ b/pkgs/by-name/au/audiothekar/package.nix
@@ -20,6 +20,11 @@ buildDotnetModule rec {
 
   projectFile = "Audiothekar.sln";
 
+  # > Unable to use package assets cache due to I/O error. This can occur when
+  # > the same project is built more than once in parallel. Performance may be
+  # > degraded, but the build result will not be impacted.
+  enableParallelBuilding = false;
+
   doCheck = false;
 
   nugetDeps = ./deps.json;
