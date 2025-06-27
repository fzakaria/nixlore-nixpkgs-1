From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: Add patch to fix CVE-2025-52555
Date: Fri, 27 Jun 2025 00:49:10 +0000
Message-ID: <420380.c3010904659@nixpkgs.nixlore.dev>
In-Reply-To: <420380@nixpkgs.nixlore.dev>
References: <420380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420380#issuecomment-3010904659
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I haven't looked into it yet, but it sounds like the fix is client-side right?

@benaryorg Yes.

> whether I can just test using a client and then get the update via the merge, so it's just about how to test this on my end.

Indeed, the current Ceph NixOS VM tests don't test `ceph-fuse`, ~but use the kernel mount~ (**Edit:** The NixOS tests don't test CephFS at all, only the cluster status). We should probably add that.

However, since this patch is already in Ceph for ~9 months in Ceph 17, and only affects `ceph-fuse`, it is unlikely to break anything and likely quite safe to merge overall.
