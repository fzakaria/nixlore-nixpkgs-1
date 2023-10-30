From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: expose `lib.cli` namespace to `lib`
Date: Mon, 30 Oct 2023 20:45:12 +0000
Message-ID: <263969.r1705033405@nixpkgs.nixlore.dev>
In-Reply-To: <263969@nixpkgs.nixlore.dev>
References: <263969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263969#pullrequestreview-1705033405
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

My light preference is to move `lib` towards _not_ exposing everything at the top level. A reason is that sometimes function names make sense in multiple domains, such as `lib.strings.hasPrefix`, `lib.lists.hasPrefix` and `lib.path.hasPrefix`, all of which exist now, but `lib.hasPrefix` is the string version for backwards compatibility.

> I often see them reimplemented in modules which want to generate args based on the module settings. I believe one of the contributing factors to this could be that they aren't exposed to lib directly

I don't think changing this from `lib.cli.toGNUCommandLine` to `lib.toGNUCommandLine` helps very much. If discoverability is a problem, we should instead improve the docs, write more tutorials, make use of this function more often, etc.
