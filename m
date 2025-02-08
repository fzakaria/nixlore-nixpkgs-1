From: "sgbeal" <sgbeal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sqlite: 3.48 will break some assumptions in the package definition
Date: Sat, 08 Feb 2025 17:14:34 +0000
Message-ID: <352802.c2645855282@nixpkgs.nixlore.dev>
In-Reply-To: <352802@nixpkgs.nixlore.dev>
References: <352802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352802#issuecomment-2645855282
X-GitHub-Login: sgbeal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would sqlite add support for this flag as well?

The short answer is, after having read the docs for `--oldincludedir`, no[^1]. It requires installation-time semantics which have no use for/in the sqlite project, so would effectively be dead code for us. The longer answer is, as is so often the case, "it depends," but that particular feature would require a _thoroughly convincing_ justification.

That said: it is conceivable that [the autosetup project](https://github.com/msteveb/autosetup/), which is what sqlite uses since version 3.48.0, would be willing to slip that in as an alias for `--includedir`.

[^1]: i say that as the one who would be tasked with adding it!
