From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yaziPlugins: update on 2025-06-06
Date: Fri, 06 Jun 2025 09:48:02 +0000
Message-ID: <414418.rc2131890112@nixpkgs.nixlore.dev>
In-Reply-To: <414418.patch.46ba7cd45088@nixpkgs.nixlore.dev>
References: <414418@nixpkgs.nixlore.dev> <414418.patch.46ba7cd45088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414418#discussion_r2131890112
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yazi/plugins/update.py b/pkgs/by-name/ya/yazi/plugins/update.py
> @@ -17,16 +19,17 @@ def run_command(cmd: str, capture_output: bool = True) -> str:
> [...]
>  
>  
>  def get_plugin_info(nixpkgs_dir: str, plugin_name: str) -> Dict[str, str]:
>      """Get plugin repository information from Nix"""
> -    owner = run_command(f"nix eval --raw -f {nixpkgs_dir} yaziPlugins.\"{plugin_name}\".src.owner")
> -    repo = run_command(f"nix eval --raw -f {nixpkgs_dir} yaziPlugins.\"{plugin_name}\".src.repo")
> +    owner = run_command(f'nix eval --impure --raw -f {nixpkgs_dir} "yaziPlugins.{plugin_name}.src.owner"')
> +    repo = run_command(f'nix eval --impure --raw -f {nixpkgs_dir} "yaziPlugins.{plugin_name}.src.repo"')

Why is `--impure` required now?
