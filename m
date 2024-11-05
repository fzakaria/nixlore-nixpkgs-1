From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/docker: keep live-restore disabled by default
Date: Tue, 05 Nov 2024 10:22:59 +0000
Message-ID: <348983.rc1829098634@nixpkgs.nixlore.dev>
In-Reply-To: <348983.patch.a96e4d9bfe33@nixpkgs.nixlore.dev>
References: <348983@nixpkgs.nixlore.dev> <348983.patch.a96e4d9bfe33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348983#discussion_r1829098634
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
> @@ -52,10 +52,26 @@ in
> [...]
> +          freeformType = settingsFormat.type;
> +          options = {
> +            live-restore = mkOption {
> +              type = types.bool;
> +              # Prior to NixOS 24.11, this was set to true by default, while upstream defaulted to false.
> +              # Keep the option unset to follow upstream defaults
> +              default = versionOlder config.system.stateVersion "24.11";
> +              defaultText = literalExpression "versionOlder config.system.stateVersion \"24.11\"";

```suggestion
              defaultText = literalExpression "lib.versionOlder config.system.stateVersion \"24.11\"";
```
