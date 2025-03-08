From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/crowdsec: init
Date: Sat, 08 Mar 2025 17:56:30 +0000
Message-ID: <387625.rc1986125445@nixpkgs.nixlore.dev>
In-Reply-To: <387625.patch.f3e14e4cc453@nixpkgs.nixlore.dev>
References: <387625@nixpkgs.nixlore.dev> <387625.patch.f3e14e4cc453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387625#discussion_r1986125445
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -0,0 +1,867 @@
> [...]
> +          data_dir = mkDefault stateDir;
> +          simulation_path = mkDefault simulationFile;
> +          hub_dir = mkDefault hubDir;
> +          index_path = mkDefault (lib.strings.normalizePath "${stateDir}/hub/.index.json");
> +          notification_dir = mkDefault notificationsDir;
> +          plugin_dir = mkDefault pluginDir;
> +          pattern_dir = mkDefault patternsDir;
> +        };

I don't think we really support changing those, so most of them should not be using mkDefault
