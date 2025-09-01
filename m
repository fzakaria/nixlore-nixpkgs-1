From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ersatztv: init at 25.8.0; nixos/ersatztv init module
Date: Mon, 01 Sep 2025 14:16:18 +0000
Message-ID: <348655.rc2314088507@nixpkgs.nixlore.dev>
In-Reply-To: <348655.patch.5cf1b92c066f@nixpkgs.nixlore.dev>
References: <348655@nixpkgs.nixlore.dev> <348655.patch.5cf1b92c066f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348655#discussion_r2314088507
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ersatztv.nix b/nixos/modules/services/misc/ersatztv.nix
> @@ -0,0 +1,126 @@
> [...]
> +
> +      transcodeDir = mkOption {
> +        type = path;
> +        default = "/var/lib/etv-transcode";
> +        description = ''
> +          Temporary transcode directory
> +        '';
> +      };

I'd make both `transcodeDir` and `configDir` sub-folders of the service's state directory, rather than two different folders under `/var/lib`.

Something like: `/var/lib/ersatztv/transcode` and `/var/lib/ersatztv/config`.
