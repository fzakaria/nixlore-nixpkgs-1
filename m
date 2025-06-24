From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/newt: init
Date: Tue, 24 Jun 2025 21:27:42 +0000
Message-ID: <414337.rc2164945320@nixpkgs.nixlore.dev>
In-Reply-To: <414337.patch.9501130c3886@nixpkgs.nixlore.dev>
References: <414337@nixpkgs.nixlore.dev> <414337.patch.9501130c3886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414337#discussion_r2164945320
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/newt.nix b/nixos/modules/services/networking/newt.nix
> @@ -0,0 +1,166 @@
> [...]
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +
> +    assertions = map (opt: {
> +      assertion = cfg.${opt} != null;
> +      message = "services.newt.${opt} must be provided when Newt is enabled.";
> +    }) (builtins.attrNames cfg);

Instead of an assertion for everything, remove the flags if the associated option is `null`.
