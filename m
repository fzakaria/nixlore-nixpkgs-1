From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/shadow: introduce security.shadow.enable
Date: Sat, 18 May 2024 20:26:23 +0000
Message-ID: <312187.rc1605892604@nixpkgs.nixlore.dev>
In-Reply-To: <312187.rc1605794468@nixpkgs.nixlore.dev>
References: <312187@nixpkgs.nixlore.dev> <312187.rc1605794468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312187#discussion_r1605892604
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/shadow.nix b/nixos/modules/programs/shadow.nix
> @@ -138,101 +150,111 @@ in
> [...]
> -        mkSetuidRoot = source: {
> -          setuid = true;
> -          owner = "root";
> -          group = "root";
> -          inherit source;
> +      security.pam.services = {
> +        chsh = { rootOK = true; };
> +        chfn = { rootOK = true; };

SGTM, done.
