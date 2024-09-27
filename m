From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.05] emacs: do not allow webkitgtk on Emacs >= 30
Date: Fri, 27 Sep 2024 01:18:42 +0000
Message-ID: <344740.rc1777898655@nixpkgs.nixlore.dev>
In-Reply-To: <344740.patch.70dfde41fe65@nixpkgs.nixlore.dev>
References: <344740@nixpkgs.nixlore.dev> <344740.patch.70dfde41fe65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344740#discussion_r1777898655
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -88,7 +88,7 @@
>  , withWebP ? lib.versionAtLeast version "29"
>  , withX ? !(stdenv.isDarwin || noGui || withPgtk)
>  , withXinput2 ? withX && lib.versionAtLeast version "29"
> -, withXwidgets ? !stdenv.isDarwin && !noGui && (withGTK3 || withPgtk)
> +, withXwidgets ? !stdenv.hostPlatform.isDarwin && !noGui && (withGTK3 || withPgtk) && (lib.versionOlder version "30") # XXX: upstream bug 66068 precludes newer versions of webkit2gtk (https://lists.gnu.org/archive/html/bug-gnu-emacs/2024-09/msg00695.html)

`hostPlatform` seem not necessary

```console
> nix repl github:nixos/nixpkgs/nixos-24.05                                                                                                                             2:19Nix 2.24.8
Type :? for help.
Loading installable 'github:nixos/nixpkgs/nixos-24.05#'...
Added 5 variables.
nix-repl> legacyPackages.x86_64-linux.stdenv.isDarwin              
false

nix-repl> legacyPackages.x86_64-linux.stdenv.hostPlatform.isDarwin
false
```
