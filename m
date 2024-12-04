From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zfs: warnIf kernel is not LTS, add LTS flag to kernels
Date: Wed, 04 Dec 2024 03:17:27 +0000
Message-ID: <361573.c2516080644@nixpkgs.nixlore.dev>
In-Reply-To: <361573@nixpkgs.nixlore.dev>
References: <361573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361573#issuecomment-2516080644
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I consider this fixing the symptom not the problem, and users will continue to have issues.

Yup, that's the purpose of this PR.

We just simply cannot realistically fight the underlying problem, so fighting the symptom is all we can do.

> Throughout the years various people have tried multiple options to solve the kernel support being removed for the latest zfs compatible version, and yet we have only a history of awkward workarounds and footguns.
> 
> I'll kindly ask again, can we mark kernels as deprecated/insecure for a short time prior to tree removal? I'll even offer to remove the kernel from the tree once we have a zfs package that can move past it.

Using an EOL kernel is not at all a great solution. It's also not like this is a rare occurrence; it happens practically every year. You'd be running an EOL kernel for large portions of the year, sometimes multiple months at a time.

Even if we kept EOL kernels for a bit longer as an escape hatch (which I'm also in support of), I'd want this warning to exist.

***

I just remembered that this issue actually also bit me at one point. I may have not had to deal with migrating my gaming machine/workstation to and away from ZFS and deal with not being able to update in between had this warning existed back then.
