From: "posch" <posch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/munge: update the systemd service
Date: Tue, 19 Dec 2023 12:56:23 +0000
Message-ID: <275080.rc1431369751@nixpkgs.nixlore.dev>
In-Reply-To: <275080.rc1429292673@nixpkgs.nixlore.dev>
References: <275080@nixpkgs.nixlore.dev> <275080.rc1429292673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275080#discussion_r1431369751
X-GitHub-Login: posch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/munge.nix b/nixos/modules/services/security/munge.nix
> @@ -45,19 +45,25 @@ in
> [...]
> -      after = [ "network.target" ];
> +      wants = [
> +        "network-online.target"
> +        "time-sync.target"
> +      ];
> +      after = [
> +        "network-online.target"
> +        "time-sync.target"

synchronized time is actually important for munge. slurm doesn't work if system times differ too much.
I just checked our CentOS/Rocky cluster, and the systemd units for munge also wait for time-sync.target.
I have no preference wrt network-online vs network. For some units it's import to wait for network-online, but I haven't seen problems with munge here.
