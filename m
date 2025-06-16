From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumble: switch to unity build for 70% compilation speed improvement
Date: Mon, 16 Jun 2025 10:23:57 +0000
Message-ID: <405385.c2975992278@nixpkgs.nixlore.dev>
In-Reply-To: <405385@nixpkgs.nixlore.dev>
References: <405385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405385#issuecomment-2975992278
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upstream uses that option on their build server, so we should too.

Same here.. Please don't use "because upstream does thing x too" as a reason. "For compilation speed", which you did in the commit title, is enough.

It's clear that there is a significant improvement on compilation speed. So I've compared the times with #405384 applied in addition.

Without Ninja

```
real	2m51,167s
user	0m5,613s
sys	0m2,144s
```

With Ninja

```
real	2m40,752s
user	0m4,875s
sys	0m2,023s
```

I will do a bit research if it has other side effects, but otherwise I'm fine with it.
