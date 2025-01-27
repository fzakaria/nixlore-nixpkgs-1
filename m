From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subversion: remove obsolete Darwin cruft
Date: Mon, 27 Jan 2025 00:20:56 +0000
Message-ID: <371316.rc1929901818@nixpkgs.nixlore.dev>
In-Reply-To: <371316.rc1929901210@nixpkgs.nixlore.dev>
References: <371316@nixpkgs.nixlore.dev> <371316.rc1929901210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371316#discussion_r1929901818
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/subversion/default.nix b/pkgs/applications/version-management/subversion/default.nix
> @@ -64,10 +60,9 @@ let
>            "man"
>          ];
>  
> -        nativeBuildInputs = lib.optionals needsAutogen [
> +        nativeBuildInputs = [
>            autoconf
>            libtool
> -          python3

Same as ofborg reports:

```bash
  > Copying autoconf helper: /nix/store/3xazlg7rj74565l14msbqlihhw50v24j-libtool-2.4.7/share/libtool/build-aux/config.sub
       > Python 2.7 or later is required to run autogen.sh
       > If you have a suitable Python installed, but not on the
       > PATH, set the environment variable PYTHON to the full path
       > to the Python executable, and re-run autogen.sh
       For full logs, run 'nix log /nix/store/a6yja4533vpg83s0qr7wiwakln2m6w7m-subversion-1.14.5.drv'.
