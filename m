From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: allow running shellcheck on generated systemd scripts
Date: Fri, 07 Jun 2024 08:42:05 +0000
Message-ID: <311394.rc1630856414@nixpkgs.nixlore.dev>
In-Reply-To: <311394.rc1627490659@nixpkgs.nixlore.dev>
References: <311394@nixpkgs.nixlore.dev> <311394.rc1627490659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311394#discussion_r1630856414
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/ec2-data.nix b/nixos/modules/virtualisation/ec2-data.nix
> @@ -46,19 +47,20 @@ with lib;
> [...]
> +            mkdir -p /etc/ssh
> +            chown 0755 /etc/ssh
>  
>              if [ -s "$userData" ]; then
>                key="$(sed 's/|/\n/g; s/SSH_HOST_DSA_KEY://; t; d' $userData)"
>                key_pub="$(sed 's/SSH_HOST_DSA_KEY_PUB://; t; d' $userData)"
> -              if [ -n "$key" -a -n "$key_pub" -a ! -e /etc/ssh/ssh_host_dsa_key ]; then
> +              if [ -n "$key" ] && [ -n "$key_pub" ] && [ ! -e /etc/ssh/ssh_host_dsa_key ]; then

Yeah, but it also doesn't matter much, I think. I don't have strong feelings either way, but it may be slightly nicer to stick to posix? I don't mind changing this if you or anyone else feels strongly about this.
