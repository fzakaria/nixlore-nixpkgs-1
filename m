From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zfs: warnIf kernel is not LTS, add LTS flag to kernels
Date: Tue, 03 Dec 2024 23:58:57 +0000
Message-ID: <361573.c2515828617@nixpkgs.nixlore.dev>
In-Reply-To: <361573@nixpkgs.nixlore.dev>
References: <361573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361573#issuecomment-2515828617
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We might actually want to extend this to other kernel modules (e.g. Nvidia would be a good candidate) as those are likely to have the same ailment.

Though to their credit, Nvidia usually at least gets an update out for the next kernel before the previous one is EOL. Still, you shouldn't for example use `_latest` as it still takes them a while. 

There are OOT kernel module which only depend on extremely stable kernel interfaces that can be used with practically any kernel but most OOT modules should probably only be used/supported on LTS kernels.

I'll keep this to ZFS for this PR though as it's the most prominent case.
