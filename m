From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta: fix `hasNoMaintainers` for missing `maintainers` attr
Date: Wed, 20 Nov 2024 22:13:22 +0000
Message-ID: <357674.c2489643702@nixpkgs.nixlore.dev>
In-Reply-To: <357674@nixpkgs.nixlore.dev>
References: <357674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357674#issuecomment-2489643702
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It might even complain about fetchers? That might be why it’s like that currently.

Could add a check if it's got `outputMode` set and skip when it does.

> I assume `length (attrs.meta.maintainers or [ ]) == 0` is probably bad for eval perf or something.

Yeah, maybe doing a `hasAttr` first instead of `or` might be better.
