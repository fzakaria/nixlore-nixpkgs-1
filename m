From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/logrotate: harden systemd unit
Date: Mon, 09 Sep 2024 00:31:30 +0000
Message-ID: <339050.rc1749414913@nixpkgs.nixlore.dev>
In-Reply-To: <339050.rc1749117700@nixpkgs.nixlore.dev>
References: <339050@nixpkgs.nixlore.dev> <339050.rc1749117700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339050#discussion_r1749414913
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/logrotate.nix b/nixos/modules/services/logging/logrotate.nix
> @@ -240,12 +240,55 @@ in
> [...]
> +        RestrictSUIDSGID = true;
> +        SystemCallArchitectures = "native";
> +        SystemCallFilter = [
> +          "@system-service"
> +          "~@privileged @resources"
> +          "@chown"
> +        ];
> +        UMask = "137";

Oops, that was supposed to be `0027`, which should be fairly uncontroversial.

Means 0640 for files and 0750 for directories, preventing logs from becoming world-readable, but allowing access to be delegated by group membership.
