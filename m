From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/munge: update the systemd service
Date: Sun, 17 Dec 2023 22:29:04 +0000
Message-ID: <275080.rc1429292673@nixpkgs.nixlore.dev>
In-Reply-To: <275080.patch.b27c3e8252a3@nixpkgs.nixlore.dev>
References: <275080@nixpkgs.nixlore.dev> <275080.patch.b27c3e8252a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275080#discussion_r1429292673
X-GitHub-Login: SomeoneSerge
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

The motivation is that `nixosTests.slurm` shows warnings such as `control # [   17.073884] slurmctld[769]: error: High latency for 1000 calls to gettimeofday(): 4676 microseconds`, and I was thinking we could add the optional dependency on `time-sync.target` to all of the slurm-related services, and we could also enable ntp in the nixos test. That'd clean up the test's logs, and the test could also serve as a piece of documentation for the nixos module
