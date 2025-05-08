From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postgresql: move postStart into separate unit
Date: Thu, 08 May 2025 10:51:26 +0000
Message-ID: <403645.c2862612863@nixpkgs.nixlore.dev>
In-Reply-To: <403645@nixpkgs.nixlore.dev>
References: <403645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403645#issuecomment-2862612863
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So now I do question how much #346886 is actually about "recovering from backup" or about "ensure style options". Hmm....

I think we still need to solve it, even without considering ensure-style options. I changed the pgBackRest service to not use ensure stuff anymore, but I am still hitting the recovery problem immediately when I try to actually restore in a real-world scenario. I have multiple downstream services that depend on PostgreSQL being ready for write access. Some to do the app's migrations, some to just do simple things as `LISTEN ..;`. Neither is possibly during recovery.

Of course, every downstream could roll their own wait loop until the PostgreSQL service becomes read-write - but that's kind of stupid. The NixOS module should really provide this feature.

To do something like it, we imho have two choices:
- We add a separate `postgresql-write-ready.target` and keep the service the same. This would mean that downstream users have to explicitly depend on this new target, if they need to write. And it also means that ensure options will still be more broken than they need to.
- We do it like proposed in this PR. Yes, we improve ensure options this way, but as said earlier, that's not the intent primarily.

WDYT @Ma27? I don't want to add stuff that you're explicitly not supportive of - but at the same time we need to solve the "recover from backup" story in a sensible way.

Edit: Of course there is a third option, and that would be to wait for recovery to be finished **in** the service (ExecStartPost). But we had concerns about timeouts etc. in #346886 about that.
