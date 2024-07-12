From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/vim:_add_enable_option_and_link_`/share/v?= =?utf-8?q?im-plugins`_only_when_=E2=80=A6?=
Date: Fri, 12 Jul 2024 10:41:48 +0000
Message-ID: <326162.rc1675668072@nixpkgs.nixlore.dev>
In-Reply-To: <326162.patch.5f56edf0b98a@nixpkgs.nixlore.dev>
References: <326162@nixpkgs.nixlore.dev> <326162.patch.5f56edf0b98a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326162#discussion_r1675668072
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/vim.nix b/nixos/modules/programs/vim.nix
> @@ -1,25 +1,31 @@
> [...]
>  
> -  config = lib.mkIf cfg.defaultEditor {
> -    environment.systemPackages = [ cfg.package ];
> -    environment.variables = { EDITOR = lib.mkOverride 900 "vim"; };
> +  # TODO: convert it into assert after 24.11 release
> +  config = lib.mkIf (cfg.enable || cfg.defaultEditor) {
> +    warnings = lib.mkIf (cfg.defaultEditor && !cfg.enable) [
> +      "programs.vim.defaultEditor will only work if programs.vim.enable is enabled, will be encfored after the 24.11 release"

typo: "encfored"
