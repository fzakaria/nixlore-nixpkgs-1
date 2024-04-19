From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/devpi-server: init
Date: Fri, 19 Apr 2024 17:05:11 +0000
Message-ID: <305286.rc1572672254@nixpkgs.nixlore.dev>
In-Reply-To: <305286.patch.52e0ad744d55@nixpkgs.nixlore.dev>
References: <305286@nixpkgs.nixlore.dev> <305286.patch.52e0ad744d55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305286#discussion_r1572672254
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/devpi-server.nix b/nixos/modules/services/misc/devpi-server.nix
> @@ -0,0 +1,125 @@
> [...]
> +      description = "The port on which Devpi Server will listen.";
> +    };
> +
> +    openFirewall = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = "Opens the port used by the firewall.";
> +    };

```suggestion
    openFirewall = mkEnableOption "opening the default ports in the firewall for Devpi Server";
```

You can also use mkEnableOption here :)
