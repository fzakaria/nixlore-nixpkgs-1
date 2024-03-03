From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Tabby: bump 0.7.0 -> 0.8.3 and add systemd service
Date: Sun, 03 Mar 2024 19:18:11 +0000
Message-ID: <292873.rc1510356212@nixpkgs.nixlore.dev>
In-Reply-To: <292873.patch.d9188fc882a4@nixpkgs.nixlore.dev>
References: <292873@nixpkgs.nixlore.dev> <292873.patch.d9188fc882a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292873#discussion_r1510356212
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tabby.nix b/nixos/modules/services/misc/tabby.nix
> @@ -0,0 +1,183 @@
> [...]
> +        (lib.mkIf (!cfg.usageCollection) {
> +          TABBY_DISABLE_USAGE_COLLECTION = "1";
> +        })
> +      ];
> +    in {
> +      services.tabby = {
> +        wantedBy = [ "multi-user.target" ];
> +        description = "Server for local large language models";

+"for code completion"
