From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubeswitch: fix broken package; add nixos module
Date: Thu, 15 Feb 2024 06:29:53 +0000
Message-ID: <288162.rc1490477880@nixpkgs.nixlore.dev>
In-Reply-To: <288162.patch.262222169f97@nixpkgs.nixlore.dev>
References: <288162@nixpkgs.nixlore.dev> <288162.patch.262222169f97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288162#discussion_r1490477880
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/kubeswitch.nix b/nixos/modules/programs/kubeswitch.nix
> @@ -0,0 +1,54 @@
> [...]
> +            done
> +          '';
> +        };
> +      in
> +      mkIf cfg.enable {
> +        environment.systemPackages = [ cfg.package ];
> +
> +        programs.bash.interactiveShellInit = ''

Maybe an if checking bash or zsh is enabled before may be useful here.
