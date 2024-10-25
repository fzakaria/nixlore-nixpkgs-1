From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/40] mailctl: delete unused source files
Date: Fri, 25 Oct 2024 12:12:49 +0000
Message-ID: <351154.patch.b84e822858af@nixpkgs.nixlore.dev>
In-Reply-To: <351154@nixpkgs.nixlore.dev>
References: <351154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351154/commits/b84e822858af980539ffc70556bb97a2969e0df7
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was forgotten when the mailctl attribute was removed.
---
 pkgs/tools/networking/mailctl/default.nix | 97 -----------------------
 1 file changed, 97 deletions(-)
 delete mode 100644 pkgs/tools/networking/mailctl/default.nix

diff --git a/pkgs/tools/networking/mailctl/default.nix b/pkgs/tools/networking/mailctl/default.nix
deleted file mode 100644
index 2e6233269280..000000000000
--- a/pkgs/tools/networking/mailctl/default.nix
+++ /dev/null
@@ -1,97 +0,0 @@
-{ mkDerivation
-, fetchFromGitHub
-, aeson
-, base
-, base64
-, bytestring
-, containers
-, directory
-, hsyslog
-, http-conduit
-, lib
-, network-uri
-, optparse-applicative
-, pretty-simple
-, process
-, random
-, strings
-, template-haskell
-, text
-, time
-, twain
-, unix
-, utf8-string
-, warp
-, yaml
-}:
-mkDerivation rec {
-  pname = "mailctl";
-  version = "0.9.2";
-
-  src = fetchFromGitHub {
-    owner = "pdobsan";
-    repo = "mailctl";
-    rev = version;
-    hash = "sha256-frT+fRJpixSvpb2+C34Z47zbMqvmDHdESItXb9YVbfU=";
-  };
-
-  isLibrary = true;
-  isExecutable = true;
-
-  libraryHaskellDepends = [
-    aeson
-    base
-    base64
-    bytestring
-    containers
-    directory
-    hsyslog
-    http-conduit
-    network-uri
-    optparse-applicative
-    pretty-simple
-    process
-    random
-    strings
-    template-haskell
-    text
-    time
-    twain
-    unix
-    utf8-string
-    warp
-    yaml
-  ];
-
-  executableHaskellDepends = [
-    aeson
-    base
-    base64
-    bytestring
-    containers
-    directory
-    hsyslog
-    http-conduit
-    network-uri
-    optparse-applicative
-    pretty-simple
-    process
-    random
-    strings
-    template-haskell
-    text
-    time
-    twain
-    unix
-    utf8-string
-    warp
-    yaml
-  ];
-
-  description = "OAuth2 tool for mail clients";
-  homepage = "https://github.com/pdobsan/mailctl";
-  changelog = "https://github.com/pdobsan/mailctl/releases/tag/${version}";
-  license = lib.licenses.bsd3;
-  maintainers = with lib.maintainers; [ aidalgol ];
-  mainProgram = "mailctl";
-}
