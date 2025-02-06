From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Thu, 06 Feb 2025 14:58:39 +0000
Message-ID: <379731.rc1944879367@nixpkgs.nixlore.dev>
In-Reply-To: <379731.rc1944604616@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.rc1944604616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r1944879367
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gcr/4.nix b/pkgs/development/libraries/gcr/4.nix
> @@ -18,14 +18,14 @@
> [...]
>    python3,
>    shared-mime-info,
>    systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
>  }:
> -
>  stdenv.mkDerivation rec {
>    pname = "gcr";
>    version = "4.3.0";

```patch
--- a/pkgs/development/libraries/gcr/4.nix
+++ b/pkgs/development/libraries/gcr/4.nix
@@ -31,8 +31,9 @@ stdenv.mkDerivation rec {
   version = "4.3.0";
 
   outputs = [
-    "out"
     "bin"
+    "out" # ssh agent
+    "lib"
     "dev"
     "devdoc"
   ];
@@ -102,11 +103,16 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     patchShebangs gcr/fixtures/
+
+    substituteInPlace gcr/gcr-ssh-agent.service.in \
+      --replace-fail "@libexecdir@/gcr-ssh-agent" "$out/libexec/gcr-ssh-agent"
   '';
 
   postFixup = ''
     # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
     moveToOutput "share/doc" "$devdoc"
+
+    moveToOutput "libexec/gcr-ssh-agent" "$out"
   '';
 
   passthru = {
```

But not sure it is worth it.
