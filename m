From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: pin python311
Date: Sun, 07 Jul 2024 12:18:56 +0000
Message-ID: <325207.c2212431375@nixpkgs.nixlore.dev>
In-Reply-To: <325207@nixpkgs.nixlore.dev>
References: <325207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325207#issuecomment-2212431375
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what about
```
--- a/pkgs/tools/admin/awscli2/default.nix
+++ b/pkgs/tools/admin/awscli2/default.nix
@@ -1,6 +1,6 @@
 { lib
 , stdenv
-, python3
+, python311
 , groff
 , less
 , fetchFromGitHub
@@ -12,6 +12,7 @@
 }:
 
 let
+  python3 = python311;
   py = python3 // {
     pkgs = python3.pkgs.overrideScope (final: prev: {
       sphinx = prev.sphinx.overridePythonAttrs (prev: {
```
instead so as to be compatible with #324786?
