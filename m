From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ctrld: init at 1.3.3
Date: Fri, 19 Jan 2024 02:57:32 +0000
Message-ID: <275730.rc1458228965@nixpkgs.nixlore.dev>
In-Reply-To: <275730.patch.662352127b7d@nixpkgs.nixlore.dev>
References: <275730@nixpkgs.nixlore.dev> <275730.patch.662352127b7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275730#discussion_r1458228965
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ctrld.nix b/nixos/modules/services/networking/ctrld.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +    networking.nameservers = mkDefault [ "127.0.0.1" ];
> +
> +    environment.etc."ctrld/ctrld.toml".source = settingsFormat.generate "ctrld.toml" cfg.settings;
> +
> +    systemd.services.ctrld = {
> +      description = "ctrld proxy client";

I think DNS is a keyword I'd like to see if I were a sysadmin looking at `systemctl list-units`.

```suggestion
      description = "Multiclient DNS forwarding proxy";
```
