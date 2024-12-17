From: "lilioid" <lilioid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networkmanager: add options to supply secrets to connection profiles based on secret files
Date: Tue, 17 Dec 2024 16:36:13 +0000
Message-ID: <352960.rc1888851779@nixpkgs.nixlore.dev>
In-Reply-To: <352960.rc1888629760@nixpkgs.nixlore.dev>
References: <352960@nixpkgs.nixlore.dev> <352960.rc1888629760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352960#discussion_r1888851779
X-GitHub-Login: lilioid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nm-file-secret-agent.nix b/nixos/modules/services/networking/nm-file-secret-agent.nix
> @@ -0,0 +1,135 @@
> [...]
> +        type = types.bool;
> +        defaultText = "true if entries are configured, false otherwise";
> +        default = (length cfg.ensureProfiles.secrets.entries) > 0;
> +        description = "Wether to enable an additonal agent that provides configured secrets to NetworkManager profiles";
> +        example = "true";
> +      };
> +      package = mkPackageOption pkgs "nm-file-secret-agent" {
> +        pkgsText = "self.packages";

a leftover from when i developed the module as part of its own flake where `self.packages` was a marker for me to know that it referred to the packages included by the flake. It's fixed now.
