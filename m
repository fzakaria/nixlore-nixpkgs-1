From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lasuite-drive: init
Date: Wed, 13 May 2026 20:42:47 +0000
Message-ID: <409878.rc3237329360@nixpkgs.nixlore.dev>
In-Reply-To: <409878.patch.36114916a325@nixpkgs.nixlore.dev>
References: <409878@nixpkgs.nixlore.dev> <409878.patch.36114916a325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409878#discussion_r3237329360
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lasuite-drive.nix b/nixos/modules/services/web-apps/lasuite-drive.nix
> @@ -0,0 +1,523 @@
> [...]
> +      "AF_UNIX"
> +    ];
> +    RestrictNamespaces = true;
> +    RestrictRealtime = true;
> +    RestrictSUIDSGID = true;
> +    SystemCallArchitectures = "native";
> +    UMask = "0077";
> +    EnvironmentFile = optional (cfg.environmentFile != null) cfg.environmentFile;

Make it `environmentFiles` and pass an empty list by default.
