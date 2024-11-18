From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: Added a randomizedDelaySec option to ZFS autoscrub/trim timers
Date: Mon, 18 Nov 2024 01:33:38 +0000
Message-ID: <287505.c2481751365@nixpkgs.nixlore.dev>
In-Reply-To: <287505@nixpkgs.nixlore.dev>
References: <287505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287505#issuecomment-2481751365
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would have liked a release note for this. I have scrub times set per-machine to avoid triggering a scrub during busy hours, and the change from no randomized delay to 'up to six hours' was sufficient to occasionally push scrubs into periods of active use, with noticeable performance degradation as a result.

It is also not clear to me why _defaulting_ to a non-0 value is desirable; synchronised scrub times only matter if you have multiple ZFS-using machines providing some shared service (e.g. nodes in a cluster, backend web-servers behind a proxy), and thus wish to avoid *all* of them suffering the performance impact simultaneously. That is something of a niche case, and one where the user is relatively likely to be aware of this type of issue (and thus more likely to configure away from the default).
