From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make all version metadata fields configurable
Date: Sat, 23 Nov 2024 04:17:37 +0000
Message-ID: <358296.rc1855069174@nixpkgs.nixlore.dev>
In-Reply-To: <358296.rc1855059682@nixpkgs.nixlore.dev>
References: <358296@nixpkgs.nixlore.dev> <358296.rc1855059682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358296#discussion_r1855069174
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
> @@ -75,7 +75,7 @@ in
>        };
>  
>        release = mkOption {
> -        readOnly = true;
> +        internal = true;

> Downstreams know where to look and can override them,

Am I misunderstanding something? `internal` omits the option from the manual while `readOnly` options are also *cannot* be overriden. Or is your point that such downstream use-cases must/ought fork nixpkgs and manually update the field? In any case, I agree is #351736 is a much better solution.
