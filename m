From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: fix evaluation failure when `fonts.packages` contains path
Date: Tue, 28 May 2024 02:07:44 +0000
Message-ID: <315149.c2134233847@nixpkgs.nixlore.dev>
In-Reply-To: <315149@nixpkgs.nixlore.dev>
References: <315149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315149#issuecomment-2134233847
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know whether there is user really add a path that contains CJK fonts to fonts.packages and expecting that Steam to work out-of-box.

> I would prefer to ... symlinkJoin all pathes in fonts.packages into a package

IMHO, this use case is not common and  is not worth supporting.  I doubt they cannot specify those fonts as packages.  More like a package issue of those fonts.



> Whatever, the most important thing now is to fix the broken evalution

Affected users can change/set programs.steam.fontPackages as a local workaround.

---


I still think changing the type of fonts.packages to `package` is a good idea.  A bit stronger type leads to much simpler steam module code.
