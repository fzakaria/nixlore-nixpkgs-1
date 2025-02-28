From: "rypervenche" <rypervenche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blueman doesn't use locales
Date: Fri, 28 Feb 2025 12:05:46 +0000
Message-ID: <339683.c2690481350@nixpkgs.nixlore.dev>
In-Reply-To: <339683@nixpkgs.nixlore.dev>
References: <339683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339683#issuecomment-2690481350
X-GitHub-Login: rypervenche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking more at this, it looks like perhaps due to the `wrapPythonProgramsIn` in `postFixup`, blueman-applet is only looking for the locale files inside of (on my current system):

`/nix/store/kjgslpdqchx1sm7a5h9xibi5rrqcqfnl-python3-3.12.8/share/locale/`

I would be happy to make a PR to fix this, but I'm not quite sure how to make the locales available inside of the `wrapPythonProgramsIn` environment. Any help would be greatly appreciated.

Thanks!
