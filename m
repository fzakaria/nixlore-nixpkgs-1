From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: expose `enableCET` as overridable argument, default `permissive`
Date: Mon, 04 Mar 2024 00:42:41 +0000
Message-ID: <288052.c1975462832@nixpkgs.nixlore.dev>
In-Reply-To: <288052@nixpkgs.nixlore.dev>
References: <288052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288052#issuecomment-1975462832
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Does this also affect dependencies of a program where this needs to be disabled?
> The glibc INSTALL section only mentions the opposite case when using `--enable-cet=permissive`, i.e. that a CET-enabled program must not dlopen a non-CET program, so I’m not sure

That is a detail I had missed - I think you're right and that it's only for `dlopen`. I guess the idea is that libs you're linked against can probably be trusted, but the "immediate failure" is to protect against a program being tricked into opening a `.so` without CET support and disabling the protection.

Still, I'd argue that our preferred mode should be permissive, at least to start with.

A little bit more detail on support in various components here: https://lpc.events/event/7/contributions/729/attachments/496/903/CET-LPC-2020.pdf
