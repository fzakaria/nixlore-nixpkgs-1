From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fzf: fix bash with `fuzzyCompletion`
Date: Sun, 21 Apr 2024 18:09:41 +0000
Message-ID: <304608.rc1573872847@nixpkgs.nixlore.dev>
In-Reply-To: <304608.patch.dd64d6285889@nixpkgs.nixlore.dev>
References: <304608@nixpkgs.nixlore.dev> <304608.patch.dd64d6285889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304608#discussion_r1573872847
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fzf.nix b/nixos/modules/programs/fzf.nix
> @@ -15,11 +15,11 @@ in
>      environment.systemPackages = lib.mkIf (cfg.keybindings || cfg.fuzzyCompletion) [ pkgs.fzf ];
>  
>      programs = {
> -      bash.interactiveShellInit = lib.optionalString cfg.fuzzyCompletion ''
> +      bash.promptPluginInit = lib.mkAfter (lib.optionalString cfg.fuzzyCompletion ''

```suggestion
      # load after programs.bash.enableCompletion
      bash.promptPluginInit = lib.mkAfter (lib.optionalString cfg.fuzzyCompletion ''
```
