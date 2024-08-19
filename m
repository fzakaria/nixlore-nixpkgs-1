From: "Ludovico Piero" <lewdovico@gnuweeb.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] samrewritten: fix `.desktop` file
Date: Mon, 19 Aug 2024 23:15:40 +0000
Message-ID: <335940.patch.85a6ff509f7c@nixpkgs.nixlore.dev>
In-Reply-To: <335940@nixpkgs.nixlore.dev>
References: <335940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335940/commits/85a6ff509f7c257b032c1e7336dc3e4ee0bd7ecb
X-GitHub-Login: LudovicoPiero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ludovico Piero <lewdovico@gnuweeb.org>
---
 pkgs/by-name/sa/samrewritten/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/sa/samrewritten/package.nix b/pkgs/by-name/sa/samrewritten/package.nix
index 0d0a06ee92a3..d689a1feb089 100644
--- a/pkgs/by-name/sa/samrewritten/package.nix
+++ b/pkgs/by-name/sa/samrewritten/package.nix
@@ -34,6 +34,11 @@ stdenv.mkDerivation (finalAttrs: {
     yajl
   ];
 
+  postInstall = ''
+    substituteInPlace $out/share/applications/samrewritten.desktop \
+      --replace-fail "Exec=/usr/bin/samrewritten" "Exec=samrewritten"
+  '';
+
   passthru.updateScript = unstableGitUpdater { };
 
   meta = {
