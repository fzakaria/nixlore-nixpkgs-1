From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add meta.repository field
Date: Fri, 29 Mar 2024 12:50:59 +0000
Message-ID: <294347.c2027198655@nixpkgs.nixlore.dev>
In-Reply-To: <294347@nixpkgs.nixlore.dev>
References: <294347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294347#issuecomment-2027198655
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this will be 4 trivial lines of code, essentially the equivalent to adding an undocumented field to a struct and nothing else.

Exact.

> i fail to see how this is an improvement over the current situation.

If this is not an improvement, at least it will not make things worse.

Further, it will provide a core boilerplate that will not be changed by outside concerns.

You know, annoying corner cases like

- [_sometime srcs is an attrset (even though it should only be a list)_](https://github.com/NixOS/nixpkgs/pull/294347#issuecomment-2021424882),
- [__a transient value only reachable by ofborg-eval recursing for derivations__](https://github.com/NixOS/nixpkgs/issues/293838#issuecomment-2010139884)...
- ~~arguably~~ [performance issues](https://github.com/NixOS/nixpkgs/pull/294347#issuecomment-2027940507)
- packages that [src can fail to eval](https://github.com/NixOS/nixpkgs/pull/294347#issuecomment-2028085319)
  - [Especially "it worked on my machine" issues](https://github.com/NixOS/nixpkgs/pull/294347#issuecomment-2028288290)
- . . .
