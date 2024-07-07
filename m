From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-hookshot: init module
Date: Sun, 07 Jul 2024 12:54:40 +0000
Message-ID: <323196.rc1667688240@nixpkgs.nixlore.dev>
In-Reply-To: <323196.patch.6974feb92c0c@nixpkgs.nixlore.dev>
References: <323196@nixpkgs.nixlore.dev> <323196.patch.6974feb92c0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323196#discussion_r1667688240
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/hookshot.nix b/nixos/modules/services/matrix/hookshot.nix
> @@ -0,0 +1,127 @@
> [...]
> +      registrationFile = lib.mkOption {
> +        type = lib.types.path;
> +        description = ''
> +          Appservice registration file.
> +          As it contains communication tokens, you may not want to add this to the publicly readable Nix store in some scenarios.
> +          '';
> +        example = ''
> +          pkgs.writeFile "matrix-hookshot-registration" \'\'

```suggestion
          pkgs.writeText "matrix-hookshot-registration" \'\'
```
