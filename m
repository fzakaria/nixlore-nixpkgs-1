From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gamin, fileschanged: remove
Date: Sun, 01 Sep 2024 12:49:38 +0000
Message-ID: <305197.rc1740098810@nixpkgs.nixlore.dev>
In-Reply-To: <305197.patch.bc4dad0dcf91@nixpkgs.nixlore.dev>
References: <305197@nixpkgs.nixlore.dev> <305197.patch.bc4dad0dcf91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305197#discussion_r1740098810
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/codeblocks/default.nix b/pkgs/applications/editors/codeblocks/default.nix
> @@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ pkg-config file zip wrapGAppsHook3 ];
>    buildInputs = [ wxGTK32 gtk3 ]
> -    ++ lib.optionals contribPlugins [ hunspell gamin boost ];
> +    ++ lib.optionals contribPlugins [ hunspell boost ];

Looks like it needs also [disabling filemanager](https://github.com/Distrotech/codeblocks/blob/58262dd449801fe91c75924ae1500675032b14f1/configure.ac#L189C15-L189C37) since that pulls in gamin:

```patch
--- a/pkgs/applications/editors/codeblocks/default.nix
+++ b/pkgs/applications/editors/codeblocks/default.nix
@@ -119,7 +119,7 @@ stdenv.mkDerivation rec {
   preConfigure = "substituteInPlace ./configure --replace /usr/bin/file ${file}/bin/file";
   postConfigure = lib.optionalString stdenv.isLinux "substituteInPlace libtool --replace ldconfig ${stdenv.cc.libc.bin}/bin/ldconfig";
   configureFlags = [ "--enable-pch=no" ] ++ lib.optionals contribPlugins [
-    ("--with-contrib-plugins" + lib.optionalString stdenv.isDarwin "=all,-FileManager,-NassiShneiderman")
+    ("--with-contrib-plugins=all,-FileManager" + lib.optionalString stdenv.isDarwin ",-NassiShneiderman")
     "--with-boost-libdir=${boost}/lib"
   ];
   postInstall = lib.optionalString stdenv.isDarwin ''
```
