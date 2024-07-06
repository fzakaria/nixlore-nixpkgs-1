From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/fcgiwrap: refactor to fix permissions
Date: Sat, 06 Jul 2024 16:45:05 +0000
Message-ID: <318599.c2211816278@nixpkgs.nixlore.dev>
In-Reply-To: <318599@nixpkgs.nixlore.dev>
References: <318599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318599#issuecomment-2211816278
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not familiar with how advisory are handled. In particular, who should write and publish them, and where?

We recently started to publish them in the following Discourse sub category: https://discourse.nixos.org/c/announcements/security/56

I was starting to craft something up but it's all your work so if you want to do it please help yourself (and thanks for your work on this :heart: ). Do not hesitate to post it in the [#security-discuss Matrix room](https://matrix.to/#/#security-discuss:nixos.org) if you want some reviews before publishing it.


> I don't think there's any way we can backport anything without breaking any existing setup.

I have the same conclusion but maybe we could at least add an assertion throwing a message when `services.fcgiwrap.user` and `services.fcgiwrap.group` are null linking to the advisory. Yes, it would break things but that would make people aware of the situation. If they still want to go with it they can set `services.fcgiwrap.user = "root";` and `services.fcgiwrap.group = "root";` explicitly.
