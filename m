From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubeswitch: fix broken package; add nixos module
Date: Sun, 25 Feb 2024 10:51:45 +0000
Message-ID: <288162.rc1501794309@nixpkgs.nixlore.dev>
In-Reply-To: <288162.patch.262222169f97@nixpkgs.nixlore.dev>
References: <288162@nixpkgs.nixlore.dev> <288162.patch.262222169f97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288162#discussion_r1501794309
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/kubeswitch.nix b/nixos/modules/programs/kubeswitch.nix
> @@ -0,0 +1,54 @@
> [...]
> +      mkIf cfg.enable {
> +        environment.systemPackages = [ cfg.package ];
> +
> +        programs.bash.interactiveShellInit = ''
> +          source ${shell_files}/share/${cfg.command_name}_init.bash
> +          source ${shell_files}/share/${cfg.command_name}_completion.bash
> +        '';
> +        programs.zsh.interactiveShellInit = ''

Same here.
