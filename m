From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/apparmor: policy activation tristate and policy path support
Date: Sun, 08 Dec 2024 01:08:47 +0000
Message-ID: <356796.rc1874589090@nixpkgs.nixlore.dev>
In-Reply-To: <356796.patch.e87b9b1f3e4c@nixpkgs.nixlore.dev>
References: <356796@nixpkgs.nixlore.dev> <356796.patch.e87b9b1f3e4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356796#discussion_r1874589090
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/apparmor.nix b/nixos/modules/security/apparmor.nix
> @@ -42,22 +51,55 @@ in
> [...]
> +                  description = "The profile file contents. Incompatible with path.";
> +                  type = types.lines;
> +                };
> +
> +                path = lib.mkOption {
> +                  type = types.nullOr types.path;
> +                  default = null;
> +                  description = "A path of a profile file to include. Incompatible with profile.";

```suggestion
                  description = "A path of a profile file to include. Incompatible with profile.";
                  type = types.nullOr types.path;
                  default = null;
```
Nitpick for consistency with other declarations
