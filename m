From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/munge: update the systemd service
Date: Mon, 18 Dec 2023 15:27:16 +0000
Message-ID: <275080.rc1430306077@nixpkgs.nixlore.dev>
In-Reply-To: <275080.rc1429292673@nixpkgs.nixlore.dev>
References: <275080@nixpkgs.nixlore.dev> <275080.rc1429292673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275080#discussion_r1430306077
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

Synchronizing the time does remove the warnings, and logs without warnings are more convenient to read 🤷🏻
