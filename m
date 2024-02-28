From: "jmarmstrong1207" <jmarmstrong1207@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gxml: init at 0.20.3
Date: Wed, 28 Feb 2024 09:05:54 +0000
Message-ID: <292024.c1968530313@nixpkgs.nixlore.dev>
In-Reply-To: <292024@nixpkgs.nixlore.dev>
References: <292024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292024#issuecomment-1968530313
X-GitHub-Login: jmarmstrong1207
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Currently, there are a few issues I've found and not sure how to fix:
> > ```
> > * cpp files that try accessing it via #include <gxml/gxml.h> won't find it because it's being installed at `/include/gxml-0.20/gxml/gxml.h` instead of `/include/gxml/gxml.h`. I'm not sure of the standard way of fixing this.
> > 
> > * When the above is fixed, the cpp file has trouble doing `#include <glib-object.h>`. adding glib to buildInputs does not work.
> > ```
> >
> >
> >
> >
> >
> >
> >
> >
> >
> >
> >
> > I made the package.nix based off of the flake.nix as I've said before, so I'm not sure why these issues are happening. This is my first PR afterall!
>
> How are you building the files? Using pkg-config to get the cflags is the recommended method.

this is my mkShell. I have added pkg-config per your suggestion and it cannot find glib-object.h still
```
{ pkgs ? import <nixpkgs> {} }:
  let
    gxml = import /home/critzlez/.config/nixos/gxml.nix;
  in
  with pkgs;
  pkgs.mkShell {
    buildInputs = [
      pkg-config
      gcc
      glib
      gxml
    ];
}
```
If I solve the error where it can't find <gxml/gxml.h> by moving the gxml folder, this is the exact error:
`fatal error: glib-object.h: No such file or directory`

gxml.h itself references #include <glib-object.h>, which is where it's coming from

The cpp file im using to test this is simply:
```
#include <gxml/gxml.h>

int main()
{
	return 0;
}
```
