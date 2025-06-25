From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/3]_cc-wrapper:_use_64=E2=80=90bit_file_and_time_types_?= =?utf-8?q?on_32=E2=80=90bit_platforms?=
Date: Wed, 25 Jun 2025 22:46:46 +0000
Message-ID: <420063.patch.0fb84d30f8fa@nixpkgs.nixlore.dev>
In-Reply-To: <420063@nixpkgs.nixlore.dev>
References: <420063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420063/commits/0fb84d30f8facc2f9557f4ca8ec73c90e72e04cf
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is going to be such a great commit message when it’s
written. Seriously you’re hardly going to believe it. It’ll be
like, wow, this is such a good idea that I’m hitting the merge
button immediately. Retroactively, even. By the time you are reading
the commit message you will have already merged it into Nixpkgs
forever. It’ll be 2038 and everything will be great and it’ll
all be thanks to you.
---
 pkgs/build-support/cc-wrapper/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index a4b4573082f4..2c9b56906c7e 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -670,6 +670,12 @@ stdenvNoCC.mkDerivation {
       + optionalString (!isArocc) ''
         echo "-B${libc_lib}${libc.libdir or "/lib/"}" >> $out/nix-support/libc-crt1-cflags
       ''
+      # Hey, don’t merge this until Emily has written a really great
+      # comment here. It would be so embarrassing. Seriously, do you
+      # want this to end up in the Git log for all of eternity?
+      + optionalString (targetPlatform.libc == "glibc" && targetPlatform.is32bit) ''
+        echo '-D_FILE_OFFSET_BITS=64 -D_TIME_BITS=64' >> $out/nix-support/libc-cflags
+      ''
       + optionalString (!(cc.langD or false)) ''
         echo "-${
           if isArocc then "I" else "idirafter"
