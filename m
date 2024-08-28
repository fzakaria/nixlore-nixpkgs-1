From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/foot: init
Date: Wed, 28 Aug 2024 13:41:52 +0000
Message-ID: <333390.rc1734704195@nixpkgs.nixlore.dev>
In-Reply-To: <333390.rc1734610257@nixpkgs.nixlore.dev>
References: <333390@nixpkgs.nixlore.dev> <333390.rc1734610257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333390#discussion_r1734704195
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/foot/default.nix b/nixos/modules/programs/foot/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +      description = ''
> +        Include theme from https://codeberg.org/dnkl/foot/src/branch/master/themes.
> +      '';
> +    };
> +
> +    enableBashIntergration = lib.mkEnableOption "foot bash integration";
> +    enableFishIntergration = lib.mkEnableOption "foot fish integration";
> +    enableZshIntergration = lib.mkEnableOption "foot zsh integration";

To be clear, I mean `lib.mkEnableOption "foot bash integration" // { enable = true; }`.

Hmm, I only find two NixOS modules with similar options: `programs.nix-index` and `nixos/modules/config/vte.nix`.  The former defaults to `true` while the latter defaults to `false`.

> Some of them enable it when the shell is enabled.

Could you give me some examples?

If you mean `lib.mkEnableOption "foot fish integration" // { enable = config.programs.fish.enable; }`, then it equals to my suggestion.

> Others have options for that.

I do not follow.  Could you give me some examples?
