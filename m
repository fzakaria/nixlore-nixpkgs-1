From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: add option to load pool credentials into kernel keyring
Date: Fri, 19 Jul 2024 22:20:19 +0000
Message-ID: <324918.c2240376512@nixpkgs.nixlore.dev>
In-Reply-To: <324918@nixpkgs.nixlore.dev>
References: <324918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324918#issuecomment-2240376512
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if we should do like systemd-cryptsetup does and just set the key name to a constant by default? I mean we could even use cryptsetup as the key name.

We could do, and/or maybe just set it as default.
When using something like `pam_systemd_loadkey` it can be defined on PAM level  which key should be used to unlock, which would not need to hardcode the key name (which could be useful if someone is that paranoid to have different unlocking keys), tho i see that this might be a more rare setup.

That would then have the implication, that the either the last key that was inserted wins the unlock game. I am okay with that on my setups.

(waiting for further feedback before changing code here)

>  Maybe just useKeyringForCredentials?

That totally make sense to me, i just hadnt something better in mind.


> Ideally, IMO, we'd have per-pool options for stuff like this, so the key name could be customized per-pool. But that's a broader refactor I'd like to do some day encompassing more changes than just that, so we probably shouldn't worry about it here.

So i guess you mean that i can configure options that might apply on pool setting via a attrs set structure?
make sense to me and also then one could obviously define it more granular (also e.G set `cryptsetup` as default name for rootfs pools [in case it should be loaded in general], which then nicely combines with the other tooling).
I could also try to give it a shot and then we could see if that meets the criteria.

Me in general does not have much hurry in getting the PR merged, i use a fork anyways and due to limitations in the PAM sddm config i can anyways not inject `pam_systemd_loadkey` without overriding everything (which feels wrong).
So we can do a refactor before form my end.
