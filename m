From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: add extraSetFlags to configure daemon
Date: Fri, 10 May 2024 07:18:50 +0000
Message-ID: <309551.rc1596363998@nixpkgs.nixlore.dev>
In-Reply-To: <309551.patch.81a58be20b46@nixpkgs.nixlore.dev>
References: <309551@nixpkgs.nixlore.dev> <309551.patch.81a58be20b46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309551#discussion_r1596363998
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -115,7 +115,9 @@ in {
>        script = ''
>          status=$(${config.systemd.package}/bin/systemctl show -P StatusText tailscaled.service)
>          if [[ $status != Connected* ]]; then

What is the usecase though? This will only work if tailscale is not connected yet, but in this case it won't work without auth-key.
If you need to change stuff like `--advertise-routes` it makes sense to implement this as a separate [`tailscale set`](https://tailscale.com/kb/1080/cli#set) call
