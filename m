From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gxml: init at 0.20.3
Date: Wed, 28 Feb 2024 08:52:20 +0000
Message-ID: <292024.c1968507517@nixpkgs.nixlore.dev>
In-Reply-To: <292024@nixpkgs.nixlore.dev>
References: <292024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292024#issuecomment-1968507517
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently, there are a few issues I've found and not sure how to fix:
>
>     * cpp files that try accessing it via #include <gxml/gxml.h> won't find it because it's being installed at `/include/gxml-0.20/gxml/gxml.h` instead of `/include/gxml/gxml.h`. I'm not sure of the standard way of fixing this.
>
>     * When the above is fixed, the cpp file has trouble doing `#include <glib-object.h>`. adding glib to buildInputs does not work.
>
>
> I made the package.nix based off of the flake.nix as I've said before, so I'm not sure why these issues are happening. This is my first PR afterall!

How are you building the files? Using pkg-config to get the cflags is the recommended method.
