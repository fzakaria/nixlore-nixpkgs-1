From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vim: assert that both enable and defaultEditor is set
Date: Tue, 01 Jul 2025 11:13:45 +0000
Message-ID: <421449.rc2177297616@nixpkgs.nixlore.dev>
In-Reply-To: <421449.patch.0aaa8960cb14@nixpkgs.nixlore.dev>
References: <421449@nixpkgs.nixlore.dev> <421449.patch.0aaa8960cb14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421449#discussion_r2177297616
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/vim.nix b/nixos/modules/programs/vim.nix
> @@ -17,10 +17,12 @@ in
> [...]
> -  # TODO: convert it into assert after 24.11 release
>    config = lib.mkIf (cfg.enable || cfg.defaultEditor) {
> -    warnings = lib.mkIf (cfg.defaultEditor && !cfg.enable) [
> -      "programs.vim.defaultEditor will only work if programs.vim.enable is enabled, which will be enforced after the 24.11 release"
> +    assertions = [
> +      {
> +        assertion = cfg.defaultEditor && cfg.enable;
> +        mesage = "{option}`programs.vim.defaultEditor` requires {option}`programs.vim.enable` to be set to true.";

```suggestion
        message = "{option}`programs.vim.defaultEditor` requires {option}`programs.vim.enable` to be set to true.";
```
