From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/apparmor: policy activation tristate and policy path support
Date: Mon, 02 Dec 2024 20:50:20 +0000
Message-ID: <356796.rc1866595658@nixpkgs.nixlore.dev>
In-Reply-To: <356796.patch.e87b9b1f3e4c@nixpkgs.nixlore.dev>
References: <356796@nixpkgs.nixlore.dev> <356796.patch.e87b9b1f3e4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356796#discussion_r1866595658
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/apparmor.nix b/nixos/modules/security/apparmor.nix
> @@ -42,22 +51,55 @@ in
> [...]
> +                  ];
> +                  # should enforce really be the default?
> +                  # the docs state that this should only be used once one is REALLY sure nothing's gonna break
> +                  default = "enforce";
> +                };
> +
> +                profile = lib.mkOption {
> +                  description = "The policy of the profile. Incompatible with path.";

```suggestion
                  description = "The policy of the profile, i.e. the desired content of `/etc/apparmor.d/<name>.conf`. Incompatible with path.";
```
I'm not very familiar with apparmor but the current formulation is really obscure to me.
