From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/openafsServer: give users the possibility of specifying privileged administrators declaratively
Date: Tue, 15 Oct 2024 10:01:49 +0000
Message-ID: <336793.c2413449235@nixpkgs.nixlore.dev>
In-Reply-To: <336793@nixpkgs.nixlore.dev>
References: <336793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336793#issuecomment-2413449235
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know this is not directly related to this PR but it also highlights the issue: Hard-coding `localhost` is not a good idea, because sometimes the server does not listen on localhost at all but only on the primary interface (when using `-rxbind` server options).  This case is currently not handled by the systemd scripts.  In this PR the problem gets a new quality, because it is not so easy anymore to fix by `mkForce`'ing the correct `ExecStart` and `ExecStop` command lines.

The logic should be as follows:
- if `advertisedAddresses != []` use the first advertised address
- otherwise use `localhost`

This makes it an error to use `-rxbind` without also specifying `advertisedAddresses`, which I find okay.  This also makes it an error to use a whole subnet for the first advertised address (which is permitted by the netInfo specification).

The user interface could be made safer by abstracting `-rxbind` into its own option, which can then enforce the necessary behaviour.  On the other hand, a piece of documentation may suffice, because `-rxbind` needs a lot of administrator knowledge already to be useful.  So, they are likely going to figure out the mechanics anyway by looking at the NixOS module (and the documentation).

Otherwise the PR looks fine. Thank you.
