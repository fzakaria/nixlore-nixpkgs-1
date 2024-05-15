From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: fix data corruption on shutdown
Date: Wed, 15 May 2024 15:13:20 +0000
Message-ID: <311971.rc1601829967@nixpkgs.nixlore.dev>
In-Reply-To: <311971.patch.9d8bf352fcbd@nixpkgs.nixlore.dev>
References: <311971@nixpkgs.nixlore.dev> <311971.patch.9d8bf352fcbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311971#discussion_r1601829967
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -190,5 +190,25 @@ in
> [...]
> +    # On host shutdown, containers are still running and needs to be stopped for avoiding data corruption.
> +    systemd.services.killall-k3s = {
> +      # "killall-k3s" is used as service name, because naming `k3s-*` introduces a loop at `k3s-killall.sh`, delaying shutdown.
> +      description = "Executes k3s-killall.sh on shutdown";
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        Type = "oneshot";
> +        User = "root";

```suggestion
        User = "root";
```
I have been using this routine as `root`.
I wonder if `k3s` user has enough permission for it to work.
