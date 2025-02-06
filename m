From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Thu, 06 Feb 2025 12:02:10 +0000
Message-ID: <379731.rc1944604616@nixpkgs.nixlore.dev>
In-Reply-To: <379731.patch.c69a7311f62e@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.patch.c69a7311f62e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r1944604616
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

I wondered if it were feasible to move the libraries to the `lib` output so they do not need to depend on openssh but 

```patch
--- a/pkgs/development/libraries/gcr/4.nix
+++ b/pkgs/development/libraries/gcr/4.nix
@@ -32,6 +32,7 @@ stdenv.mkDerivation rec {
 
   outputs = [
     "out"
+    "lib"
     "bin"
     "dev"
     "devdoc"
@@ -81,6 +82,7 @@ stdenv.mkDerivation rec {
 
   mesonFlags = [
     "-Dgpg_path=${lib.getBin gnupg}/bin/gpg"
+    "--libexecdir=${placeholder "out"}/libexec"
     (lib.mesonEnable "systemd" systemdSupport)
     "--cross-file=${
       writeText "cross-file.conf" (
```

does not work because `lib/libgcr-4.so.4.3.0` depends on `libexec/gcr4-ssh-askpass`.

We would need to change the installation directory only for the ssh agent and that is not worth the hassle when openssh only causes a minor closure increase:

```ShellSession
$ nix path-info -Sh /nix/store/rsl3akpi7fdygy5c42ja561x4vhd0l50-gcr-4.3.0 /nix/store/gc0j9ywb6fhw0g537didd8jzmxkrm890-gcr-4.3.0
/nix/store/gc0j9ywb6fhw0g537didd8jzmxkrm890-gcr-4.3.0	 979.2 MiB
/nix/store/rsl3akpi7fdygy5c42ja561x4vhd0l50-gcr-4.3.0	 970.7 MiB
```
