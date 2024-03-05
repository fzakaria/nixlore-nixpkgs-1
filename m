From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Tabby: bump 0.7.0 -> 0.8.3 and add systemd service
Date: Tue, 05 Mar 2024 00:02:37 +0000
Message-ID: <292873.rc1511958052@nixpkgs.nixlore.dev>
In-Reply-To: <292873.patch.db59c4b6929a@nixpkgs.nixlore.dev>
References: <292873@nixpkgs.nixlore.dev> <292873.patch.db59c4b6929a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292873#discussion_r1511958052
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby/package.nix b/pkgs/by-name/ta/tabby/package.nix
> @@ -1,36 +1,141 @@
> [...]
> +    (optional metalSupport "metal")
> +  ];
> +
> +  warnIfMultipleAccelerationMethods = configured: (let
> +    len = builtins.length configured;
> +    result = if len == 0 then "cpu" else (builtins.head configured);
> +  in
> +    # lib.warnIf (len > 1) "multiple acceleration methods available: ${toString availableAccelerations}" "cpu"

Is this comment meant to still be here?
