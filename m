From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amule: fix and improve
Date: Sun, 14 Dec 2025 05:47:33 +0000
Message-ID: <403310.rc2616747780@nixpkgs.nixlore.dev>
In-Reply-To: <403310.rc2274903938@nixpkgs.nixlore.dev>
References: <403310@nixpkgs.nixlore.dev> <403310.rc2274903938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403310#discussion_r2616747780
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/amuled.nix b/nixos/modules/services/networking/amuled.nix
> @@ -1,89 +1,506 @@
> [...]
> +      Enabled = lib.mkOption {
> +        type = types.enum [
> +          0
> +          1
> +        ];
> +        default = 0;
> +        description = "Set to 1 to enable the web server";
> +      };

I meant for internal use in the Nixpkgs module, so the user-facing options can accept boolean types, and the module will translate the Nix boolean into the `0/1` value that Amule expects. The purpose of a module should be to translate these type quirks from each application into one cohesive configuration language expressed in Nix.
