From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-folder-size-exporter: init at 0.5.1
Date: Thu, 05 Sep 2024 17:19:28 +0000
Message-ID: <318540.rc1745909167@nixpkgs.nixlore.dev>
In-Reply-To: <318540.rc1742409010@nixpkgs.nixlore.dev>
References: <318540@nixpkgs.nixlore.dev> <318540.rc1742409010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318540#discussion_r1745909167
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/folder-size.nix b/nixos/modules/services/monitoring/prometheus/exporters/folder-size.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +    verbose = lib.mkOption {
> +      type = lib.types.bool;
> +      default = false;
> +      description = ''Enable verbose logging of service.'';
> +    };
> +
> +    directory = {

> someone may want to have it store the info on a mounted drive

Yes, but why would they want to? Does prometheus-folder-size-exporter hog disk space? If not it's better to just drop this option. If someone really wants to, they could always use a bind mount.
