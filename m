From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: fix data corruption on shutdown
Date: Wed, 15 May 2024 17:37:07 +0000
Message-ID: <311971.rc1602019288@nixpkgs.nixlore.dev>
In-Reply-To: <311971.rc1601961824@nixpkgs.nixlore.dev>
References: <311971@nixpkgs.nixlore.dev> <311971.rc1601961824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311971#discussion_r1602019288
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

Thanks for bringing awareness of the Calico/eBFP use case. I eventually want to use Calico for myself.

> I would suggest we make this possible to use, but optional so that someone could inject their own cleanup script if desired.

The script is handling the default use case for K3s. (Which currently suffers from data loss and corruption if containers aren't gracefully stopped on shutdown.)

Users can already overwrite or disable the script by overwriting `systemd.services.killall-k3s` rule. For example:
> `systemd.services.killall-k3s = lib.mkForce { };`

But this could be documented. Or if you want it to be a flag, it should be a reversed flag, for disabling this. Since default configuration already require this to avoid data loss as is.

A release note for this addition likely is desirable. Since this is a meaningful change. And should be carefully considered.

For Calico (eBPF based), ideally a solution for it should be documented and codified too.

Are you using Calico?
What do you think the actual solution for Calico is going to be?

I happen to have 2 other abstractions I use for K3s, `k3s-node` (local to node) and `k3s-cluster` (global to cluster), as NixOS module that is missing from nixpkgs.
- `k3s-node` configures node services, such as longhorn, NFS, etc. 
- `k3s-cluster` configures `k3s-node` in each node/host automatically (as defined in cluster configuration).

Any service or feature used in Kubernetes cluster I configure that way.

I wonder, the correct way of approaching this (Calico configuration). (Where should this code go.)

I am not ready to upstream my abstractions yet because it needs clean-up. My queue of to do things for K3s is quite long by now. Just another item... But still, I think, this likely a good direction to go. I just need to polish it so we can debate how acceptable this is for nixpkgs. By that logic, I keep `services.k3s` lean, mimicking upstream configuration patterns. And the services complexity goes to `k3s-node`. This was the result of a debate I had with @euank long ago. This pattern, seems a good pattern. We should be sharing these advances we have. Others will likely find it useful and can also extend it to their needs and we can benefit from mutual contributions/expertise.

(These abstractions being obviously optional.)
