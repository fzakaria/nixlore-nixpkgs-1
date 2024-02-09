From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Support systemd-gpt-auto-root
Date: Fri, 09 Feb 2024 14:32:46 +0000
Message-ID: <282022.rc1484401741@nixpkgs.nixlore.dev>
In-Reply-To: <282022.rc1484057475@nixpkgs.nixlore.dev>
References: <282022@nixpkgs.nixlore.dev> <282022.rc1484057475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282022#discussion_r1484401741
X-GitHub-Login: ElvishJerricco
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

Well, we don't include ways of using systemd-stub at this time.
