From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/scx: init module
Date: Wed, 30 Oct 2024 19:33:44 +0000
Message-ID: <352300.rc1823266392@nixpkgs.nixlore.dev>
In-Reply-To: <352300.rc1823210726@nixpkgs.nixlore.dev>
References: <352300@nixpkgs.nixlore.dev> <352300.rc1823210726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352300#discussion_r1823266392
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/scheduling/scx.nix b/nixos/modules/services/scheduling/scx.nix
> @@ -0,0 +1,114 @@
> [...]
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];
> +
> +    systemd.services.scx = {
> +      description = "SCX scheduler daemon";

In that case, my defense would be:

Let's say I am testing another scheduler `scx_bpfland`, I will stop this service (my permanent scheduler) temporarily and manually run `sudo scx_bpfland`. Not having it in `environment.systemPackages` will not have it in PATH without a `nix-shell`.
