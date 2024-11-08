From: "dbaynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel 6.6.57+ io_uring stall ("yarn install takes indefinitely")
Date: Fri, 08 Nov 2024 12:52:51 +0000
Message-ID: <353709.c2464685470@nixpkgs.nixlore.dev>
In-Reply-To: <353709@nixpkgs.nixlore.dev>
References: <353709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353709#issuecomment-2464685470
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This is a kernel bug, specifically with io_uring.
> > Edit: source: [lore.kernel.org/io-uring/2024110620-stretch-custodian-0e7d@gregkh/T#u](https://lore.kernel.org/io-uring/2024110620-stretch-custodian-0e7d@gregkh/T/#u)
> 
> I'm using this as a workaround for now:
> 
> ```nix
> boot.kernelPackages = pkgs.linuxPackages_latest;
> ```

~~There's no ZFS in the current `pkgs.linuxPackages_latest` so pinning to a nixpkgs with 6.6.56 will have to do, for me, until 6.6.60 is out.~~ [edit: I see I missed the discussion of this — serves me right for not re-reading latest messages before posting. Try 5633bcff0c6162b9e4b5f1264264611e950c8ec7 from October 9th.]

In my case (laptop, 6.6.59) shutdown is fine but delayed, (deep) sleep does not appear to resume.

Thanks, everyone.
