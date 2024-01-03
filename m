From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] watchdogd: init at 4.0; add module
Date: Wed, 03 Jan 2024 22:14:41 +0000
Message-ID: <264552.rc1441015665@nixpkgs.nixlore.dev>
In-Reply-To: <264552.patch.58cbe00eb63f@nixpkgs.nixlore.dev>
References: <264552@nixpkgs.nixlore.dev> <264552.patch.58cbe00eb63f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264552#discussion_r1441015665
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/watchdogd.nix b/nixos/modules/services/monitoring/watchdogd.nix
> @@ -0,0 +1,113 @@
> [...]
> +      ${mkPluginConf "meminfo"}
> +      ${extraConfig}
> +    '';
> +  in mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];
> +
> +    # Create the service.
> +    systemd.services.watchdogd = {

Suggestion: I saw these were mentioned in the descriptions, and I think they are relevant enough to the daemon to be put here.

```suggestion
    systemd.services.watchdogd = {
      documentation = [
        "man:watchdogd(8)"
        "man:watchdogd.conf(5)"
      ];
```
