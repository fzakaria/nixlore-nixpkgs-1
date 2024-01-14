From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dovecot: add support for sieve extensions, in particular imapsieve and pipe
Date: Sun, 14 Jan 2024 20:26:33 +0000
Message-ID: <275031.c1891063448@nixpkgs.nixlore.dev>
In-Reply-To: <275031@nixpkgs.nixlore.dev>
References: <275031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275031#issuecomment-1891063448
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are probably right on the fact this existed before, I am just finishing
mitigating the rest and then I will look further.

Le dim. 14 janv. 2024, 21:22, Marco Rebhan ***@***.***> a
écrit :

> Jan 14 20:43:39 amadeus dovecot2-pre-start[3701122]: sievec: Error: stats: open(/run/dovecot2/old-stats-mail) failed: No such file or directory
> Jan 14 20:43:39 amadeus dovecot2-pre-start[3701174]: sievec: Error: stats: open(/run/dovecot2/old-stats-mail) failed: No such file or directory
> Jan 14 20:43:40 amadeus dovecot2-pre-start[3701175]: sievec: Error: stats: open(/run/dovecot2/old-stats-mail) failed: No such file or directory
>
> Hmm, that most likely comes from line 31 in
> dovecot-2.3.21/src/lib-old-stats/stats-connection.c which is called from
> line 394 in dovecot-2.3.21/src/plugins/old-stats/stats-plugin.c. Are you
> sure that error wasn't there before? This change isn't loading the
> old-stats plugin and I'm not getting that error either (it's also
> deprecated). Either way, it shouldn't be fatal from what I can see.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/275031#issuecomment-1891062527>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AACMZREWULI3PVG47O5LYKTYOQ5APAVCNFSM6AAAAABAYQEB76VHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMYTQOJRGA3DENJSG4>
> .
> You are receiving this because you modified the open/close state.Message
> ID: ***@***.***>
>
