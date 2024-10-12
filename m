From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/saunafs: add module + test
Date: Sat, 12 Oct 2024 17:11:32 +0000
Message-ID: <347337.rc1797734232@nixpkgs.nixlore.dev>
In-Reply-To: <347337.rc1797722830@nixpkgs.nixlore.dev>
References: <347337@nixpkgs.nixlore.dev> <347337.rc1797722830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347337#discussion_r1797734232
X-GitHub-Login: markuskowa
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

It only needs to run once and not on every start. I think running `sfsmaster-init` should be a deliberate action. Even though the script has safe guard against overwriting anything, a wrong initialization can potentially wipe out all your data (e.g. what happens if the data directory is accidentally not mounted on sfs-master startup?).
