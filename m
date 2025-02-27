From: "Anton Tetov" <anton@tetov.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] liblzf: revert wrong let binding in patch
Date: Thu, 27 Feb 2025 23:09:43 +0000
Message-ID: <385666.patch.7133f618d560@nixpkgs.nixlore.dev>
In-Reply-To: <385666@nixpkgs.nixlore.dev>
References: <385666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385666/commits/7133f618d56084fce636fd0468d47a12a90e31f9
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liblzf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/liblzf/package.nix b/pkgs/by-name/li/liblzf/package.nix
index c515045a725b..693488d64db4 100644
--- a/pkgs/by-name/li/liblzf/package.nix
+++ b/pkgs/by-name/li/liblzf/package.nix
@@ -29,11 +29,11 @@ stdenv.mkDerivation (finalAttrs: {
     })
     (
       let
-        patchName = "liblzf-3.6-autoconf-20140314.patch";
+        name = "liblzf-3.6-autoconf-20140314.patch";
       in
       fetchpatch {
-        inherit patchName;
-        url = "https://src.fedoraproject.org/rpms/liblzf/raw/53da654eead51a24ac81a28e1b1c531eb1afab28/f/${patchName}";
+        inherit name;
+        url = "https://src.fedoraproject.org/rpms/liblzf/raw/53da654eead51a24ac81a28e1b1c531eb1afab28/f/${name}";
         hash = "sha256-rkhI8w0HV3fGiDfHiXBzrnxqGDE/Yo5ntePrsscMiyg=";
       }
     )
