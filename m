From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6: drop debug and developerBuild in favor of cmakeBuildType
Date: Mon, 29 Apr 2024 12:45:59 +0000
Message-ID: <307573.c2082635988@nixpkgs.nixlore.dev>
In-Reply-To: <307573@nixpkgs.nixlore.dev>
References: <307573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307573#issuecomment-2082635988
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should also test if `cmakeBuildType = "Debug"` works as expected.

Tested 
```
--- a/pkgs/development/libraries/qt-6/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase.nix
@@ -199,6 +199,9 @@ stdenv.mkDerivation rec {

   propagatedNativeBuildInputs = [ lndir ];

+  cmakeBuildType = "Debug";
+  separateDebugInfo = true;
+
   strictDeps = true;

   enableParallelBuilding = true;
```

Which do produce the debug output and `QLibraryInfo::isDebugBuild()` returns `true`.
