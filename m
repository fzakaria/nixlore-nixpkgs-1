From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/chrysalis: init module
Date: Fri, 23 May 2025 18:46:46 +0000
Message-ID: <410253.rc2105234306@nixpkgs.nixlore.dev>
In-Reply-To: <410253.patch.b14a77638b78@nixpkgs.nixlore.dev>
References: <410253@nixpkgs.nixlore.dev> <410253.patch.b14a77638b78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410253#discussion_r2105234306
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/chrysalis.nix b/nixos/modules/programs/chrysalis.nix
> @@ -0,0 +1,37 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = with pkgs; [ chrysalis ];
> +
> +    services.udev.extraRules = builtins.readFile "${chrysalisSource}/static/udev/60-kaleidoscope.rules";

```suggestion
    services.udev.packages = [ pkgs.chrysalis ];
```
`pkgs.chrysalis` already contains udev rules: https://github.com/NixOS/nixpkgs/blob/2795c506fe8fb7b03c36ccb51f75b6df0ab2553f/pkgs/by-name/ch/chrysalis/package.nix#L26-L28
