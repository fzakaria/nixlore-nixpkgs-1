From: "ahydronous" <ahydronous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd's out-of-memory killer (`oomd`) is turned on, despite kernel OoM killer (`mglru`) also being enabled on kernels past 6.2 (NixOS 24.05+)
Date: Thu, 05 Sep 2024 18:15:55 +0000
Message-ID: <338175.c2332364306@nixpkgs.nixlore.dev>
In-Reply-To: <338175@nixpkgs.nixlore.dev>
References: <338175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338175#issuecomment-2332364306
X-GitHub-Login: ahydronous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some more research because I figured maybe I was just being stupid, and perhaps more people will find this issue via search.

Good description of ideas and pros behind `oomd`:
https://engineering.fb.com/2018/07/19/production-engineering/oomd/

One of the top results about `systemd-oomd`, with a lot of complaints (but `oom-killer` also has mountains of complaints): https://www.reddit.com/r/Fedora/comments/10s06fd/why_is_systemdoomd_still_a_thing/.

Given that everything works well, it would seem that `oomd` would be the better choice as it has more information in userspace. But apparently `oomd` can be quite aggressive.

Perhaps the truth is somewhere in the middle, with a downtuned `oomd` and `min_ttl_mms` tuned to a very low value (`100`)? so it only kicks in at a time where even `oomd` is stalling.

At any rate, apologies for coming on too strongly.
