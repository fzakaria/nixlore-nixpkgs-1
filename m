From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pds: init at 0.4.74, nixos/pds: init
Date: Thu, 07 Nov 2024 19:01:59 +0000
Message-ID: <350645.rc1833209262@nixpkgs.nixlore.dev>
In-Reply-To: <350645.patch.6091da47e56b@nixpkgs.nixlore.dev>
References: <350645@nixpkgs.nixlore.dev> <350645.patch.6091da47e56b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350645#discussion_r1833209262
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pds.nix b/nixos/modules/services/web-apps/pds.nix
> @@ -0,0 +1,177 @@
> [...]
> +          ++ (optional (
> +            cfg.blobstorageDirectory != null
> +          ) "PDS_BLOBSTORE_DISK_LOCATION=${cfg.blobstorageDirectory}");
> +
> +        EnvironmentFile = cfg.environmentFiles;
> +        User = "pds";
> +        Group = "pds";
> +        StateDirectory = "pds";

If this is set, then the above `settings.dataDirectory` setting has no effect.
