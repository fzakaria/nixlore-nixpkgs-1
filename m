From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fanctrl: init at 1.0.3; add nixos module
Date: Tue, 29 Apr 2025 14:48:23 +0000
Message-ID: <388514.rc2066742158@nixpkgs.nixlore.dev>
In-Reply-To: <388514.patch.cfe95170f104@nixpkgs.nixlore.dev>
References: <388514@nixpkgs.nixlore.dev> <388514.patch.cfe95170f104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388514#discussion_r2066742158
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/fw-fanctrl.nix b/nixos/modules/hardware/fw-fanctrl.nix
> @@ -0,0 +1,125 @@
> [...]
> +                              options = {
> +                                temp = lib.mkOption {
> +                                  type = lib.types.int;
> +                                  default = 0;
> +                                  description = "Temperature at which the fan speed should be changed";
> +                                };
> +                                speed = lib.mkOption {
> +                                  type = lib.types.ints.unsigned;

```suggestion
                                  type = lib.types.ints.between 0 100;
```
if this makes sense here
