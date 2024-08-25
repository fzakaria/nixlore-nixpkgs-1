From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu_xen: sync with xen meta attributes
Date: Sun, 25 Aug 2024 16:37:19 +0000
Message-ID: <337253.c2308918403@nixpkgs.nixlore.dev>
In-Reply-To: <337253@nixpkgs.nixlore.dev>
References: <337253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337253#issuecomment-2308918403
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Probably the QEMU package should just set this based on `xenSupport` instead?

Something like this? `maintainers = if enableXen then if (xen.meta.maintainers != [ ]) then (with maintainers; [ eelco qyliss ]) ++ xen.meta.maintainers else [ ] else (with maintainers; [ eelco qyliss ]);`

Is there a better way to write a conditional like that? I imagine an useful thing would be a `//` update, but for lists instead of sets. I'd also like to avoid repeating the maintainers list.
