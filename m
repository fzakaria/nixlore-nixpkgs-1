From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dsym: init at 1.0.3
Date: Tue, 24 Jun 2025 10:04:09 +0000
Message-ID: <419494.rc2163520610@nixpkgs.nixlore.dev>
In-Reply-To: <419494.patch.372b488313b6@nixpkgs.nixlore.dev>
References: <419494@nixpkgs.nixlore.dev> <419494.patch.372b488313b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419494#discussion_r2163520610
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dsym.nix b/nixos/modules/programs/dsym.nix
> @@ -0,0 +1,50 @@
> [...]
> +  options.programs.dsym = {
> +    enable = mkEnableOption "Enable DSYM, a Python dotfile manager.";
> +
> +    machineName = mkOption {
> +      type = types.str;
> +      default = "my-machine";
> +      description = "A unique identifier for this machine.";
> +    };

```suggestion
    machineName = lib.mkOption {
      type = lib.types.str;
      default = "my-machine";
      description = "A unique identifier for this machine.";
    };
```

Same in the rest of the file
