From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/direnv: add xonsh integration
Date: Thu, 20 Feb 2025 14:16:27 +0000
Message-ID: <383435.rc1963647729@nixpkgs.nixlore.dev>
In-Reply-To: <383435.patch.9c22fc4730e4@nixpkgs.nixlore.dev>
References: <383435@nixpkgs.nixlore.dev> <383435.patch.9c22fc4730e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383435#discussion_r1963647729
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/direnv.nix b/nixos/modules/programs/direnv.nix
> @@ -94,6 +97,19 @@ in
> [...]
> +      xonsh = lib.mkIf cfg.enableXonshIntegration {
> +        extraPackages = ps: [ ps.xonsh.xontribs.xonsh-direnv ];
> +        config = ''
> +          if ${
> +            if cfg.loadInNixShell then
> +              "True"
> +            else
> +              "any(map(lambda s: s.startswith('/nix/store'), __xonsh__.env.get('PATH')))"

Oops, I think I've reversed the condition. Let me change it.
