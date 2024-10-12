From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/saunafs: add module + test
Date: Sat, 12 Oct 2024 15:53:56 +0000
Message-ID: <347337.rc1797722830@nixpkgs.nixlore.dev>
In-Reply-To: <347337.patch.d22d60f3acbb@nixpkgs.nixlore.dev>
References: <347337@nixpkgs.nixlore.dev> <347337.patch.d22d60f3acbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347337#discussion_r1797722830
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/saunafs.nix b/nixos/modules/services/network-filesystems/saunafs.nix
> @@ -0,0 +1,286 @@
> [...]
> +      master = {
> +        enable = lib.mkOption {
> +          type = lib.types.bool;
> +          description = ''
> +            Enable Saunafs master daemon.
> +
> +            You need to run `sfsmaster-init` on a freshly installed master server to
> +            initialize the `DATA_PATH` directory.

Can't we run `sfsmaster-init` in the `ExecStartPre` of the service?
