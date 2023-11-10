From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pidginPackages.pidgin-sipe: fix compile error
Date: Fri, 10 Nov 2023 01:54:44 +0000
Message-ID: <266541.rc1388784771@nixpkgs.nixlore.dev>
In-Reply-To: <266541.patch.800193d83a58@nixpkgs.nixlore.dev>
References: <266541@nixpkgs.nixlore.dev> <266541.patch.800193d83a58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266541#discussion_r1388784771
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/sipe/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/sipe/default.nix
> @@ -28,6 +28,9 @@ stdenv.mkDerivation rec {
>    configureFlags = [ "--without-dbus" ];
>    enableParallelBuilding = true;
>  
> +  # Ignore use of deprecated libxml2 function
> +  makeFlags = "CFLAGS=-Wno-error=deprecated-declarations";

Checked upstream and there's a flag to disable all the werrors https://github.com/scibian/pidgin-sipe/blob/1c403e53bdb10c9fe6bc5e466040955f70b154ab/configure.ac#L90

```suggestion
  configureFlags = [
    "--without-dbus"
    "--enable-quality-check=no"
   ];
   
  enableParallelBuilding = true;
```
