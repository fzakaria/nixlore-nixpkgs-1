From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/munge: update the systemd service
Date: Tue, 19 Dec 2023 14:02:34 +0000
Message-ID: <275080.rc1431446128@nixpkgs.nixlore.dev>
In-Reply-To: <275080.rc1429292673@nixpkgs.nixlore.dev>
References: <275080@nixpkgs.nixlore.dev> <275080.rc1429292673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275080#discussion_r1431446128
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

I did observe `gettimeofday` marked as an "error" instead of a "warning" in the logs a few times, but only in conjunction with other failures, so it was hard to say which one was the primal cause. Ultimately, I'd like to just remove this one variable out of the equation
