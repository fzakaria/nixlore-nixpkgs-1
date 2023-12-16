From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mosh: add `programs.mosh.openFirewall`
Date: Sat, 16 Dec 2023 01:58:43 +0000
Message-ID: <273313.rc1428641000@nixpkgs.nixlore.dev>
In-Reply-To: <273313.rc1424906794@nixpkgs.nixlore.dev>
References: <273313@nixpkgs.nixlore.dev> <273313.rc1424906794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273313#discussion_r1428641000
X-GitHub-Login: Enzime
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

Fixed :+1:
