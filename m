From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unifi: fix stop behavior
Date: Sun, 28 Jul 2024 22:32:03 +0000
Message-ID: <330574.rc1694349907@nixpkgs.nixlore.dev>
In-Reply-To: <330574.rc1694218710@nixpkgs.nixlore.dev>
References: <330574@nixpkgs.nixlore.dev> <330574.rc1694218710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330574#discussion_r1694349907
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unifi.nix b/nixos/modules/services/networking/unifi.nix
> @@ -128,16 +128,15 @@ in
>          Type = "simple";
>          ExecStart = "${cmd} start";
>          ExecStop = "${cmd} stop";
> +        # Send the signal to the main process so it can clean up its child processes.
> +        KillMode = "mixed";

Thanks for the suggestions, everyone. I'll see if I can come up with something that solves this. 😁

I've also been looking at the official Debian packages, but it seems like they start the service a little differently.
