From: "alexjp" <alexjp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE applications are slow in Plasma
Date: Wed, 21 May 2025 10:40:23 +0000
Message-ID: <363068.c2897472730@nixpkgs.nixlore.dev>
In-Reply-To: <363068@nixpkgs.nixlore.dev>
References: <363068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363068#issuecomment-2897472730
X-GitHub-Login: alexjp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ilsubyeega 

> I've tried at fresh installation of NixOS 25.05 Plasma, It does not seems to be worked as expected. (maybe I might be wrong that plasma was pretty slow as default)
> Did compile dynamic libraries and then append `LD_PRELOAD` to system environment.

Strange. Can you test `env | wc` or any other duplicate checker, with and without it?

BTW... I saw that you were on Linux x86-64, that was where you did the test, right? I have yet to do compatibility with other systems.

> Just in case, try using QT_DEBUG_PLUGINS=1 for verbose qt log.

I did tried it here and didn't catch any duplicate search of directories.
I am using nushell, my testing example is:

`QT_DEBUG_PLUGINS=1 konsole | complete | get stderr | lines | find -n "checking directory path" | uniq -d`
