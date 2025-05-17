From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sgrep: drop
Date: Sat, 17 May 2025 14:36:16 +0000
Message-ID: <407994.patch.12ade8b9db05@nixpkgs.nixlore.dev>
In-Reply-To: <407994@nixpkgs.nixlore.dev>
References: <407994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407994/commits/12ade8b9db0500769b8bc6b7b00bb203647c7e4c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build with gcc 14 and unmaintained upstream since 1998 [1].

[1] https://www.cs.helsinki.fi/u/jjaakkol/sgrep.html

(cherry picked from commit a160a4c3f9a34b2858ee68885b32eaba8211c3ad)
---
 pkgs/by-name/sg/sgrep/package.nix | 48 -------------------------------
 pkgs/top-level/aliases.nix        |  1 +
 2 files changed, 1 insertion(+), 48 deletions(-)
 delete mode 100644 pkgs/by-name/sg/sgrep/package.nix

diff --git a/pkgs/by-name/sg/sgrep/package.nix b/pkgs/by-name/sg/sgrep/package.nix
deleted file mode 100644
index 4c93b1b6954e..000000000000
--- a/pkgs/by-name/sg/sgrep/package.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  stdenv,
-  sgrep,
-  fetchurl,
-  runCommand,
-  lib,
-  m4,
-  makeWrapper,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "sgrep";
-  version = "1.94a";
-
-  src = fetchurl {
-    url = "https://www.cs.helsinki.fi/pub/Software/Local/Sgrep/sgrep-${version}.tar.gz";
-    sha256 = "sha256-1bFkeOOrRHNeJCg9LYldLJyAE5yVIo3zvbKsRGOV+vk=";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  postInstall = ''
-    wrapProgram $out/bin/sgrep \
-      --prefix PATH : ${lib.makeBinPath [ m4 ]}
-  '';
-
-  passthru.tests.smokeTest = runCommand "test-sgrep" { } ''
-    expr='"<foo>" __ "</foo>"'
-    data="<foo>1</foo><bar>2</bar>"
-    ${sgrep}/bin/sgrep "$expr" <<<$data >$out
-    read result <$out
-    [[ $result = 1 ]]
-  '';
-
-  meta = with lib; {
-    homepage = "https://www.cs.helsinki.fi/u/jjaakkol/sgrep.html";
-    description = "Grep for structured text formats such as XML";
-    mainProgram = "sgrep";
-    longDescription = ''
-      sgrep (structured grep) is a tool for searching and indexing text,
-      SGML, XML and HTML files and filtering text streams using
-      structural criteria.
-    '';
-    platforms = platforms.unix;
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ eigengrau ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 2317d1527cc4..b5d0a3d72e30 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1682,6 +1682,7 @@ mapAliases {
   session-desktop-appimage = session-desktop;
   sequoia = sequoia-sq; # Added 2023-06-26
   sexp = sexpp; # Added 2023-07-03
+  sgrep = throw "'sgrep' has been removed as it was unmaintained upstream since 1998 and broken with gcc 14"; # Added 2025-05-17
   shallot = throw "'shallot' has been removed as it is broken and the upstream repository was removed. Consider using 'mkp224o'"; # Added 2025-03-16
   inherit (libsForQt5.mauiPackages) shelf; # added 2022-05-17
   shell-hist = throw "'shell-hist' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
