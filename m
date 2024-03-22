From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: new meta attr for source code repository
Date: Fri, 22 Mar 2024 19:00:05 +0000
Message-ID: <293838.c2015729887@nixpkgs.nixlore.dev>
In-Reply-To: <293838@nixpkgs.nixlore.dev>
References: <293838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293838#issuecomment-2015729887
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rhendric it's certainly an option, but i'm not sure it's a good one.

instead of having nixpkgs code rely on undocumented nixpkgs behavior (which is quite common, not every obscure utility function has all of it's features publicly documented), you have external code outside the nixpkgs repo depending on undocumented behavior.

by handling it within nixpkgs, if we ever want to change the behavior of `src.meta.homepage`, all we have to do is update `check-meta.nix`, instead of telling everyone who uses `meta.repository` to change how their code works.
