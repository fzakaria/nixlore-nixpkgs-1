From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mosh: add `programs.mosh.openFirewall`
Date: Wed, 13 Dec 2023 06:34:40 +0000
Message-ID: <273313.rc1424906794@nixpkgs.nixlore.dev>
In-Reply-To: <273313.patch.5a211498edf9@nixpkgs.nixlore.dev>
References: <273313@nixpkgs.nixlore.dev> <273313.patch.5a211498edf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273313#discussion_r1424906794
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/mosh.nix b/nixos/modules/programs/mosh.nix
> @@ -1,36 +1,29 @@
> [...]
> -    withUtempter = mkOption {
> -      description = lib.mdDoc ''
> -        Whether to enable libutempter for mosh.
> -        This is required so that mosh can write to /var/run/utmp (which can be queried with `who` to display currently connected user sessions).
> -        Note, this will add a guid wrapper for the group utmp!
> -      '';
> +    withUtempter = lib.mkEnableOption (lib.mdDoc ''
> +      Whether to enable libutempter for mosh.

Same as above, your usage of `mkEnableOption` is wrong.
