From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeFontsConf: add impureFontDirectories argument
Date: Tue, 02 Jan 2024 20:30:44 +0000
Message-ID: <270245.c1874514398@nixpkgs.nixlore.dev>
In-Reply-To: <270245@nixpkgs.nixlore.dev>
References: <270245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270245#issuecomment-1874514398
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried to build my system with this but this seemed to break `python3Packages.afdko` tests:

Oh, interesting. Are you positive that this PR is the cause (I am going to assume yes – just double checking)?

After this PR, the standard fonts.conf of fontconfig itself is more pure, but not completely: it imports `/etc/fonts/conf.d` and it uses `/var/cache/fontconfig` as secondary cache. @teto can you please attach a copy of your `${fontconfig}/etc/fonts/fonts.conf` and check the contents of those impure folders?
