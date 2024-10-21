From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openthread-border-router: init at unstable-2024-10-18
Date: Mon, 21 Oct 2024 00:34:37 +0000
Message-ID: <332296.rc1807983746@nixpkgs.nixlore.dev>
In-Reply-To: <332296.patch.0c4c97066d55@nixpkgs.nixlore.dev>
References: <332296@nixpkgs.nixlore.dev> <332296.patch.0c4c97066d55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332296#discussion_r1807983746
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/openthread-border-router.nix b/nixos/modules/services/home-automation/openthread-border-router.nix
> @@ -0,0 +1,216 @@
> [...]
> +            lib.concatStringsSep " " (
> +              [ (lib.getExe' cfg.package "otbr-agent") ]
> +              ++ [ "--verbose" ]
> +              ++ [ "--backbone-ifname ${cfg.backboneInterface}" ]
> +              ++ [ "--thread-ifname ${cfg.interfaceName}" ]
> +              ++ [ "--debug-level ${toString cfg.logLevel}" ]
> +              ++ (lib.optional (cfg.rest.listenPort != 0) "--rest-listen-port ${toString cfg.rest.listenPort}")
> +              ++ (lib.optional (cfg.rest.listenAddress != "") "--rest-listen-address ${cfg.rest.listenAddress}")

```suggestion
              ++ [
                "--verbose"
                "--backbone-ifname ${cfg.backboneInterface}"
                "--thread-ifname ${cfg.interfaceName}"
                "--debug-level ${toString cfg.logLevel}"
              ]
              ++ lib.optional (cfg.rest.listenPort != 0) "--rest-listen-port ${toString cfg.rest.listenPort}"
              ++ lib.optional (cfg.rest.listenAddress != "") "--rest-listen-address ${cfg.rest.listenAddress}"
```
