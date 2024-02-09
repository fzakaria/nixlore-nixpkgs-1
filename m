From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Support systemd-gpt-auto-root
Date: Fri, 09 Feb 2024 14:39:03 +0000
Message-ID: <282022.rc1484409570@nixpkgs.nixlore.dev>
In-Reply-To: <282022.rc1484057475@nixpkgs.nixlore.dev>
References: <282022@nixpkgs.nixlore.dev> <282022.rc1484057475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282022#discussion_r1484409570
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
> @@ -329,6 +331,18 @@ in
> [...]
> +        '';
> +      }
> +      {
> +        assertion = config.boot.initrd.gptAutoRoot.enable -> config.boot.loader.systemd-boot.enable;
> +        message = ''
> +          'boot.initrd.gptAutoRoot.enable' requires systemd-boot.
> +        '';
> +      }

Well, we have a builder for ukify? We maybe can't properly check if a UKI is used, but then this assertion should be removed
