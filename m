From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openexr: change default version from 2 to 3
Date: Sat, 15 Mar 2025 23:41:22 +0000
Message-ID: <367406.c2727058970@nixpkgs.nixlore.dev>
In-Reply-To: <367406@nixpkgs.nixlore.dev>
References: <367406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367406#issuecomment-2727058970
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested all packages that had a openexr version change. When I was not sure, I've overriden the packages to use openexr_2.

Some remarks:

- libyafaray. It's not used in nixpkgs, so I can't really test it. I still switched it to openexr_3, but I can remove that if you think it's not a good idea
- exrtools : exrtopng aborts in both master and this branch, but in this branch, it converts *more* of the input images :-/ It seems broken anyway, but less with this change, if that makes sense? It could be random though.
- gmic_qt segfaults all the time, on master as well (I couldn't really test)
- gwyddion already segfaults on master when opening openexr files 
- toppler: segfaults at the same place (when entering your score) on this branch than in master 😞 

Btw, is a change in override interface considered a breaking change?

Please review again :-)
