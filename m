From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: updateScript: use upstream declarations and website generation scripts rather than parsing the website
Date: Sun, 22 Dec 2024 13:41:28 +0000
Message-ID: <365900.c2558460931@nixpkgs.nixlore.dev>
In-Reply-To: <365900@nixpkgs.nixlore.dev>
References: <365900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365900#issuecomment-2558460931
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this would imply a very specific directory structure with kernel checkouts in it. While every member of the kernel team has probably at least one checkout lying around, this would make it harder for other people to use the updater.

Also, when I look at https://git.kernel.org/pub/scm/docs/kernel/website.git/tree/pelicanconf.py?id=e6083565a79c3d711c1a76d9312b8c00e06b826b#n28

> NB: Don't add a kernel to longterm if it's the only stable kernel currently
>     listed on www.kernel.org. This will break people's scripts, so we don't
>     support doing it. Wait till there's an x.x.1 of the next stable branch.

It looks like we're not the only people using kernel.org to fetch releases.
Of course, structured data would be nicer, but I wouldn't expect the script to break soon, so I'm not sure if it's worth the effort.
