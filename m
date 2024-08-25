From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: move nix.nixPath into nix.settings.nix-path
Date: Sun, 25 Aug 2024 16:57:46 +0000
Message-ID: <336545.rc1730395693@nixpkgs.nixlore.dev>
In-Reply-To: <336545.r2259339840@nixpkgs.nixlore.dev>
References: <336545@nixpkgs.nixlore.dev> <336545.r2259339840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336545#discussion_r1730395693
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nix.nix b/nixos/modules/config/nix.nix
> @@ -221,6 +221,32 @@ in
> [...]
> +              '';
> +              description = ''
> +                The default Nix expression search path, used by the Nix
> +                evaluator to look up paths enclosed in angle brackets
> +                (e.g. `<nixpkgs>`).
> +              '';
> +            };
> +

I don't see a reason to move this to a different file. It's about channels, so I'd define it in `nix-channel.nix`.
