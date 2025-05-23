From: "NireBryce" <NireBryce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] adjustor: init at 3.6.1
Date: Fri, 23 May 2025 23:47:08 +0000
Message-ID: <347279.c2906038869@nixpkgs.nixlore.dev>
In-Reply-To: <347279@nixpkgs.nixlore.dev>
References: <347279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347279#issuecomment-2906038869
X-GitHub-Login: NireBryce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

any status on this?

the logs are long enough ago that they won't load, but it looks like this has been sitting on a nixfmt check for months

I'm unversed in nixpkgs but I really hope it's not 4 arguably-misplaced linebreaks holding this up, since that's all that shows up running nixfmt.

```diff
--- adjustor.old.nix    2025-05-23 19:54:16.286947574 -0400
+++ adjustor.fmt.nix    2025-05-23 19:55:38.520118855 -0400
@@ -1,12 +1,7 @@
-{
-  fetchFromGitHub,
-  lib,
-  python3Packages,
-
-  # Dependencies
-  kmod,
-  util-linux,
-}:
+{ fetchFromGitHub, lib, python3Packages,
+
+# Dependencies
+kmod, util-linux, }:
 python3Packages.buildPythonPackage rec {
   pname = "adjustor";
   version = "3.6.1";
@@ -30,9 +25,7 @@ python3Packages.buildPythonPackage rec {
       --replace-fail 'f"mount' 'f"${lib.getExe' util-linux "mount"}'
   '';
 
-  build-system = with python3Packages; [
-    setuptools
-  ];
+  build-system = with python3Packages; [ setuptools ];
```

maybe it's hanging on the warning that `nixfmt` is going to change in nixpkgs that's been added recently?
