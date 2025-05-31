From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/gnome/gcr-ssh-agent: init
Date: Sat, 31 May 2025 00:04:32 +0000
Message-ID: <379731.rc2116882479@nixpkgs.nixlore.dev>
In-Reply-To: <379731.patch.69534a22570e@nixpkgs.nixlore.dev>
References: <379731@nixpkgs.nixlore.dev> <379731.patch.69534a22570e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379731#discussion_r2116882479
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix b/nixos/modules/services/desktops/gnome/gcr-ssh-agent.nix
> @@ -0,0 +1,32 @@
> [...]
> +  meta = {
> +    maintainers = lib.teams.gnome.members;
> +  };
> +
> +  options = {
> +    services.gnome.gcr-ssh-agent = {
> +      enable = lib.mkEnableOption "GCR ssh-agent";
> +      package = lib.mkPackageOption pkgs "gcr_4" { };

Nit:

This will use `gcr_4` as both the "name" and "default".

"Name" is used in the option description, so often should be more human-readable and/or less specific than the actual default, which _can_ be specified separately if needed.

This will render as:

```md
# package

The gcr_4 package to use.

*Default:* `pkgs.gcr_4`
```
