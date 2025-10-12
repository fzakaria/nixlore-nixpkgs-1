From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/beszel: init
Date: Sun, 12 Oct 2025 16:10:04 +0000
Message-ID: <380731.rc2424474521@nixpkgs.nixlore.dev>
In-Reply-To: <380731.rc2424220951@nixpkgs.nixlore.dev>
References: <380731@nixpkgs.nixlore.dev> <380731.rc2424220951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380731#discussion_r2424474521
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/beszel-agent.nix b/nixos/modules/services/monitoring/beszel-agent.nix
> @@ -0,0 +1,114 @@
> [...]
> +      description = ''
> +        Extra packages to add to beszel path (such as nvidia-smi or rocm-smi).
> +      '';
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    systemd.services.beszel-agent = {

On a second note, any chance the key could be provisioned programmatically somehow? Or is it one of those things where you just have to use the GUI? It would be kinda nice to have a nixos test for all of this...

Edit: found https://github.com/henrygd/beszel/blob/1e32d136506f44f191164c857f730b675adb3812/internal/hub/hub.go#L271 and https://github.com/henrygd/beszel/blob/1e32d136506f44f191164c857f730b675adb3812/internal/hub/hub.go#L224-L227, I'll see if I can cook up something (unless anyone else wants to have a go at it)
