From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/victoriametrics: add storageLocation setting
Date: Wed, 09 Oct 2024 21:21:13 +0000
Message-ID: <347597.rc1794244143@nixpkgs.nixlore.dev>
In-Reply-To: <347597.patch.1e8a6fc99cb2@nixpkgs.nixlore.dev>
References: <347597@nixpkgs.nixlore.dev> <347597.patch.1e8a6fc99cb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347597#discussion_r1794244143
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/victoriametrics.nix b/nixos/modules/services/databases/victoriametrics.nix
> @@ -11,6 +11,13 @@ let cfg = config.services.victoriametrics; in
>          The listen address for the http interface.
>        '';
>      };
> +    storageLocation = mkOption {
> +      default = "/var/lib/victoriametrics";
> +      type = types.str;

Is there a reason against using `types.path` here?
