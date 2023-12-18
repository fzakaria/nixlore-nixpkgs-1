From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/munge: update the systemd service
Date: Mon, 18 Dec 2023 13:16:01 +0000
Message-ID: <275080.rc1430131418@nixpkgs.nixlore.dev>
In-Reply-To: <275080.rc1429292673@nixpkgs.nixlore.dev>
References: <275080@nixpkgs.nixlore.dev> <275080.rc1429292673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275080#discussion_r1430131418
X-GitHub-Login: markuskowa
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

> and we could also enable ntp in the nixos test

I think for the test itself the timing is not important.  I have never observed any problems with that. 

> thinking we could add the optional dependency on time-sync.target to all of the slurm-related services

In general: slurm does not seem to be sensitive to the system clock (at least not on startup).
