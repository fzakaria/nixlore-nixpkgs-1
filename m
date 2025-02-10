From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: 287 -> 288
Date: Mon, 10 Feb 2025 19:27:53 +0000
Message-ID: <380217.c2649033255@nixpkgs.nixlore.dev>
In-Reply-To: <380217@nixpkgs.nixlore.dev>
References: <380217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380217#issuecomment-2649033255
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The diffoscope build failure seems to be related to changed import paths between androguard v3.4.0a1 and v4.1.2.
https://github.com/androguard/androguard/blob/v3.4.0a1/androguard/core/bytecodes/apk.py
https://github.com/androguard/androguard/blob/v4.1.2/androguard/core/apk/__init__.py

The current diffoscope master uses the old import path.
https://salsa.debian.org/reproducible-builds/diffoscope/-/blob/b8e3c6cbafed2103ce8d24539d8d2510eda6ac0e/diffoscope/comparators/apk.py#L323

The latest androguard packaged by debian is 3.4.0~a1-16. https://packages.debian.org/search?keywords=androguard&searchon=names&suite=all&section=all

Just replacing the import path makes the test pass for me.

```diff
diff --git a/pkgs/tools/misc/diffoscope/default.nix b/pkgs/tools/misc/diffoscope/default.nix
index 4cac3e286de4..104cbbcad1af 100644
--- a/pkgs/tools/misc/diffoscope/default.nix
+++ b/pkgs/tools/misc/diffoscope/default.nix
@@ -124,6 +124,9 @@ python.pkgs.buildPythonApplication rec {
     # Upstream doesn't provide a PKG-INFO file
     sed -i setup.py -e "/'rpm-python',/d"
 
+    substituteInPlace diffoscope/comparators/apk.py \
+      --replace "from androguard.core.bytecodes import apk" "from androguard.core import apk"
+
     # When generating manpage, use the installed version
     substituteInPlace doc/Makefile --replace "../bin" "$out/bin"
   '';
```

I have not tested this beyond getting a successful build.
