From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: expose `enableCET` as overridable argument, default `permissive`
Date: Sun, 03 Mar 2024 21:43:59 +0000
Message-ID: <288052.c1975369079@nixpkgs.nixlore.dev>
In-Reply-To: <288052@nixpkgs.nixlore.dev>
References: <288052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288052#issuecomment-1975369079
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @ajs124 who originally implemented that.

> It's not just libs that were built on older systems, it's that we're probably going to have to disable CET on a bunch of packages that get broken by the funny stack shenanigans that CET performs (JITs maybe?). The default "hard fail" mode is probably stronger than most people are going to tolerate on a normal system.

I'm not sure I fully understand yet why this is a "new" problem: is it an existing problem or something new (given that "they've presumably not been able to test them properly until very recently")? in that case, glibc 2.39 + linux kernel >=6.6 is the cause? Asking because that might be relevant on whether we should schedule the upcoming glibc update together with this for instance.
