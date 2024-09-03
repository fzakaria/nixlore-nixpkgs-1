From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] recyclarr: disable parallel building
Date: Tue, 03 Sep 2024 20:02:19 +0000
Message-ID: <339335.patch.699b182349e6@nixpkgs.nixlore.dev>
In-Reply-To: <339335@nixpkgs.nixlore.dev>
References: <339335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339335/commits/699b182349e62582ce230c5b75a14ee2782ce50a
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/recyclarr/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/re/recyclarr/package.nix b/pkgs/by-name/re/recyclarr/package.nix
index 1ec4192bdd9c..2890f988870c 100644
--- a/pkgs/by-name/re/recyclarr/package.nix
+++ b/pkgs/by-name/re/recyclarr/package.nix
@@ -40,6 +40,8 @@ buildDotnetModule (finalAttrs: {
   '';
   patches = [ ./001-Git-Version.patch ];
 
+  enableParallelBuilding = false;
+
   dotnetRestoreFlags = [ "--configfile=${nuget-config}" ];
 
   doCheck = false;
