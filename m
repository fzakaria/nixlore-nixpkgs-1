From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: add services.openssh.package
Date: Sun, 05 May 2024 07:26:40 +0000
Message-ID: <309036.rc1590234147@nixpkgs.nixlore.dev>
In-Reply-To: <309036.rc1590157952@nixpkgs.nixlore.dev>
References: <309036@nixpkgs.nixlore.dev> <309036.rc1590157952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309036#discussion_r1590234147
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -169,6 +169,13 @@ in
> [...]
>        };
>  
> +      package = mkOption {
> +        type = types.package;
> +        default = config.programs.ssh.package;
> +        defaultText = literalExpression "programs.ssh.package";
> +        description = "OpenSSH package to use for sshd.";
> +      };

I initially considered using mkPackageOption, but decided against it, since that would set the default value to `pkgs.openssh`. This would be a breaking change, since the current default is to use `programs.ssh.package`, which users might have set.
