From: "DerRockWolf" <DerRockWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: add extraSetFlags to configure daemon
Date: Sat, 14 Sep 2024 15:06:17 +0000
Message-ID: <309551.rc1759749867@nixpkgs.nixlore.dev>
In-Reply-To: <309551.rc1596363998@nixpkgs.nixlore.dev>
References: <309551@nixpkgs.nixlore.dev> <309551.rc1596363998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309551#discussion_r1759749867
X-GitHub-Login: DerRockWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -115,7 +115,9 @@ in {
>        script = ''
>          status=$(${config.systemd.package}/bin/systemctl show -P StatusText tailscaled.service)
>          if [[ $status != Connected* ]]; then

I still don't 100% see the usecase.
If we think about a scenario where we deploy a new server with our NixOS configuration and use `extraSetFlags` we would expect that once the server is deployed we only need to SSH into it run `tailscale up`, login and authorize the new machine and after that the server should e.g., advertise itself as an exit node.

This, at least in my tests, didn't work. The changes made by `tailscale set` are simply reverted when doing the first `tailscale up`. After doing `tailscale up` we could obviously do `systemctl restart tailscaled-set.service` and it would work again, but I don't think this is the desired behavior.

It would be great if someone could also try to reproduce this. I used `tailscale debug prefs` to print the currently used settings.
