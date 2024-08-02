From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-webui: 0.3.10 -> 0.3.11
Date: Fri, 02 Aug 2024 09:46:14 +0000
Message-ID: <331504.c2264992912@nixpkgs.nixlore.dev>
In-Reply-To: <331504@nixpkgs.nixlore.dev>
References: <331504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331504#issuecomment-2264992912
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like `open-webui` is broken due to https://github.com/NixOS/nixpkgs/pull/322896, I tried with `asgiref 3.7.2` on python 3.12 and it works fine.

Here’s the diff if you’d like to try:
```
diff --git a/pkgs/development/python-modules/asgiref/default.nix b/pkgs/development/python-modules/asgiref/default.nix
index fecc4b98f490..96b073d091a7 100644
--- a/pkgs/development/python-modules/asgiref/default.nix
+++ b/pkgs/development/python-modules/asgiref/default.nix
@@ -10,7 +10,7 @@
 }:

 buildPythonPackage rec {
-  version = "3.8.1";
+  version = "3.7.2";
   pname = "asgiref";
   format = "setuptools";

@@ -20,7 +20,8 @@ buildPythonPackage rec {
     owner = "django";
     repo = "asgiref";
     rev = "refs/tags/${version}";
-    hash = "sha256-xepMbxglBpHL7mnJYlnvNUgixrFwf/Tc6b1zL4Wy+to=";
+    hash = "sha256-VW1PBh6+nLMD7qxmL83ymuxCPYKVY3qGKsB7ZiMqMu8=";
+    # hash = "sha256-xepMbxglBpHL7mnJYlnvNUgixrFwf/Tc6b1zL4Wy+to=";
   };

   propagatedBuildInputs = [ typing-extensions ];

```
