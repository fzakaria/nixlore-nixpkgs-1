From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adtool: unbreak it
Date: Fri, 02 Feb 2024 08:50:09 +0000
Message-ID: <278676.c1923347830@nixpkgs.nixlore.dev>
In-Reply-To: <278676@nixpkgs.nixlore.dev>
References: <278676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278676#issuecomment-1923347830
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I hope no Windows XP user follows this thread.

I’m not entirely sure what point you are trying to make here. WinXP still has its uses and as long as necessary precautions are taken, that may very well be the best solution. Putting it on an end-user device used to access the wider internet? Not so great. Controlling industrial machinery in an air-gapped environment? Might be your only option.

> For a distribution there’s an expectation that we ship a secure package-set.

“Secure” is not a binary choice between “secure” and “not secure”. Security is on a continuum.

> This actively breaks this assumption and this would also set a problematic precedence for similar changes in the future.

Shipping adtool means “here is a piece of software that might expose you to having your device compromised if you are using it to talk to a domain controller controlled by a malicious entity”. If someone can plop a new DC on your network, you have waaaaaay bigger problems than an old version of openldap. Realistically, what are the odds that you would be impacted by this? It’s not 0, but it’s pretty damn low. You don’t use it to connect to random domain controllers - it’s mainly used for internal networks.

> It’s unfortunate enough that we had to keep e.g. python2 after its EOL for so long.

That is a completely different beast. A language interpreter and an entire ecosystem with thousands of plugins used to write all kinds of software doing all kinds of things exposed to all kinds of hostilities vs a tool used for talking to internal, trusted servers. Apples to oranges.

> So to me this sounds like something that belongs to an unofficial overlay.

That might very well be - in any case, it’s a discussion worth having as it is of a principle nature. Did you raise it elsewhere? If not, I’ll go ahead.
