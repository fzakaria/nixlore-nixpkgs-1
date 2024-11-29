From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: don't disable IPC
Date: Fri, 29 Nov 2024 12:24:08 +0000
Message-ID: <360008.c2507715241@nixpkgs.nixlore.dev>
In-Reply-To: <360008@nixpkgs.nixlore.dev>
References: <360008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360008#issuecomment-2507715241
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not make this an option rather than the built in behavior?

Because the debugging experience is very poor and without the prior knowledge of debugging a similar issue 2 years ago in gitea where pcre2 was used in git grep I wouldn't have known what to do and just reverted the pcre change.

So technically any module using nginx can trigger this and then nginx will just crash repeatably on start up. We could write an option which states: if nginx is crashing with this dmesg line and this syscall number you need to flip this but that would be user experience from hell. Also any future change in nginx regex handling or in pcre2 can make this required. I think the jit function is causing this and whenever it is triggered, things will just crash.

> I can't reproduce this error?

You need to have a location which presumably uses complex regexs.
