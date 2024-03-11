From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A definition for option `services.gpg-agent.pinentryFlavor' is not of type `null or one of "curses", "gtk2", "gnome2", "qt", "emacs"'.
Date: Mon, 11 Mar 2024 10:04:32 +0000
Message-ID: <294698.c1988035515@nixpkgs.nixlore.dev>
In-Reply-To: <294698@nixpkgs.nixlore.dev>
References: <294698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294698#issuecomment-1988035515
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assume that `tty` getting dropped was not on purpose.

I am not sure, the top-level packages that existed before got converted, not all outputs of the pinentry package as that mechanism is no longer being used. Since there was no top level tty package before, the extra output got under the wheels. We can probably add a top-level package that only contains the tty feature if desired.

> As `tty` is a supported GUI in [gpg/pinentry](https://github.com/gpg/pinentry) and #133542 was not about dropping `tty`, I assume that `tty` getting dropped was not on purpose.

The feature itself is not dropped, all the other packages contain it in the addition of the GUI frontend.

PS: It would have been nice if your initial issue contained more information than just the error message.
