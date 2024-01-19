From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ctrld: init at 1.3.3
Date: Fri, 19 Jan 2024 03:02:28 +0000
Message-ID: <275730.rc1458231104@nixpkgs.nixlore.dev>
In-Reply-To: <275730.patch.662352127b7d@nixpkgs.nixlore.dev>
References: <275730@nixpkgs.nixlore.dev> <275730.patch.662352127b7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275730#discussion_r1458231104
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ctrld.nix b/nixos/modules/services/networking/ctrld.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +let
> +  cfg = config.services.ctrld;
> +  settingsFormat = pkgs.formats.toml {};
> +in {
> +
> +  options.services.ctrld = {
> +    enable = mkEnableOption "ctrld service";

Maybe this could be a bit more descriptive? I think the grammar of the option sounds a bit weird as well, considering the content gets appended to "Whether to enable"

How about something like this?

```suggestion
    enable = mkEnableOption "ctrld, a highly configurable DNS forwarding proxy";
```
