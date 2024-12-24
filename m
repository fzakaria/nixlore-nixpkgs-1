From: "blackheaven" <blackheaven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vivid: init module
Date: Tue, 24 Dec 2024 08:04:28 +0000
Message-ID: <345656.rc1896517251@nixpkgs.nixlore.dev>
In-Reply-To: <345656.rc1896439125@nixpkgs.nixlore.dev>
References: <345656@nixpkgs.nixlore.dev> <345656.rc1896439125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345656#discussion_r1896517251
X-GitHub-Login: blackheaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/vivid.nix b/nixos/modules/programs/vivid.nix
> @@ -0,0 +1,63 @@
> [...]
> +    environment.systemPackages = [ cfg.package ];
> +
> +    programs =
> +      let
> +        interactiveShellInit = lib.mkAfter ''
> +          export LS_COLORS="$(${lib.getExe cfg.package} generate ${cfg.theme})"
> +        '';
> +        enableLsColors = lib.mkForce false;

> I would suggest a strength of default + 1,

I've used `mkOverride 999`, which is `mkDefault - 1` (so, a higher priority), is it correct or is there a more idiomatic way to do it?

> otherwise the assertion below doesn't really work (right?)

Let me come up with a simple case.
