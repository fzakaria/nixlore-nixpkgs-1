From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv: default fixupPhase bails if setuid files got installed
Date: Mon, 01 Apr 2024 07:48:55 +0000
Message-ID: <300635.c2029333349@nixpkgs.nixlore.dev>
In-Reply-To: <300635@nixpkgs.nixlore.dev>
References: <300635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300635#issuecomment-2029333349
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume it would work to do something like
```diff
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -1424 +1424 @@ fixupPhase() {
-        if [ -e "${!output}" ]; then chmod -R u+w "${!output}"; fi
+        if [ -e "${!output}" ]; then chmod -R u+w,u-s,g-s "${!output}"; fi
```
