From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: fix data corruption on shutdown
Date: Wed, 15 May 2024 19:10:13 +0000
Message-ID: <311971.rc1602128329@nixpkgs.nixlore.dev>
In-Reply-To: <311971.rc1601961824@nixpkgs.nixlore.dev>
References: <311971@nixpkgs.nixlore.dev> <311971.rc1601961824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311971#discussion_r1602128329
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -190,5 +190,25 @@ in
>          );
>        };
>      };
> +
> +    # K3s doesn't stop containers when service is stopped.
> +    # On host shutdown, containers are still running and needs to be stopped for avoiding data corruption.
> +    systemd.services.killall-k3s = {

> I would prefer a flag and off by default, but would be fine with on by default or otherwise documented. The killall script uses kill -9/SIGKILL on your processes so I am not sure I would call it graceful for shutdown. My current use case uses kured to drain the nodes and perform reboots as needed after system updates and I manually drain if I am directly working on a node and need to reboot.

Then, killall script is not what we need here. IMO we should codify the ideal solution for avoiding data loss. Gracefully stopping containers before a shutdown/reboot seems reasonable for a default behavior. At least, I don't know when that isn't ideal?

> I am not using Calico, just know it would not be covered by the script as written and made the assumption that if it were important to a user they would at least have the documentation on how disable the existing script or otherwise inject their own.

Right. Current proposed solution doesn't seem ideal as it is then.

> Those would be cool as optional abstractions. My current use case still lets flux handle the cluster after k3s is setup so while it may not apply to me, I do like it.

I also use Flux, but it goes beyond that, because Flux is installed inside the cluster. I added those abstractions for doing extra configuration that is at host level. For example, adding extra packages to system or configuring NixOS services that are required for provisioning certain services. But it can also automate the injection of Flux (or ArgoCD, or anything else) for example.

Again, to clarify, It's discrete from `services.k3s` (which mimics upstream implementation). I likely should share some code for it, so it makes sense. But basically you could enable anything like `calico` and have it properly configured by default. Or any service abstraction. Goal would to codify how that works. Then, users can just enable it and have it properly configured by default. This obviously needs a lot of debate.

For example, I did not foresee the consequences that you guys are pointed out here. Too much optimism on my part. And my solution actually came pretty short. But that can also be a positive thing once we can benefit from each other expertise, as I said earlier. So that in the end we end up with something more solid than we would in our own.
