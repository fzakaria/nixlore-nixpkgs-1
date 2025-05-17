From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/journald: drop wanted by if socket does not exist
Date: Sat, 17 May 2025 15:02:10 +0000
Message-ID: <407696.rc2094144453@nixpkgs.nixlore.dev>
In-Reply-To: <407696.rc2093583610@nixpkgs.nixlore.dev>
References: <407696@nixpkgs.nixlore.dev> <407696.rc2093583610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407696#discussion_r2094144453
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/journald.nix b/nixos/modules/system/boot/systemd/journald.nix
> @@ -127,13 +127,13 @@ in
>          "systemd-journal-catalog-update.service"
>          "systemd-journald-sync@.service"
>        ]
> -      ++ (lib.optional (!config.boot.isContainer) "systemd-journald-audit.socket")
> +      ++ lib.optional (!config.boot.isContainer) "systemd-journald-audit.socket"

I do agree with @arianvp here on providing the full unit.
Got here because `systemd-analyze verify` complains about the partial unit installed on *boot.isContainer* machines in the current state (#360426).
I have tested this with a commit removing the optional here, and [it works just fine in terms of `systemd-analyze verify`](https://hydra.cloud.bsocat.net/build/310094#tabs-constituents).
@arianvp Should I push [that commit](https://github.com/benaryorg/nixpkgs/commit/a6bf35b0a2c996a8377c64751a95190de293b72b) as a new PR?
