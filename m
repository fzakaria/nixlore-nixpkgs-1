From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `boot.kernel.sysctl` not working in LXC containers
Date: Wed, 28 Feb 2024 17:00:09 +0000
Message-ID: <289174.c1969434431@nixpkgs.nixlore.dev>
In-Reply-To: <289174@nixpkgs.nixlore.dev>
References: <289174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289174#issuecomment-1969434431
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for testing!

>  But I don’t know if there are any problems caused by other hard-coded paths in distrobuilder.

There shouldn't be, since we patch and wrap the distrobuilder lxc generator. I audited it again after updating the patch for this fix. You can always see the resulting file by building `distrobuilder.generator`.

> And I don’t know whether using sysctl on an unprivileged container will cause the service to fail to start, and whether the startup failure will cause problems.

The PR has tests which should cover unprivileged containers. I've just updated them to add a check verifying systemd-sysctl successfully started.
