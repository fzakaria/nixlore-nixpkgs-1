From: "sanzoghenzo" <sanzoghenzo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rauthy: init
Date: Sun, 09 Mar 2025 15:39:28 +0000
Message-ID: <371091.rc1986352759@nixpkgs.nixlore.dev>
In-Reply-To: <371091.patch.00be00246b38@nixpkgs.nixlore.dev>
References: <371091@nixpkgs.nixlore.dev> <371091.patch.00be00246b38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371091#discussion_r1986352759
X-GitHub-Login: sanzoghenzo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/rauthy.nix b/nixos/modules/services/security/rauthy.nix
> @@ -0,0 +1,103 @@
> [...]
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.rauthy = {
> +      description = "rauthy";
> +      after = [
> +        "postgresql.service"
> +      ];

Should this be conditionally set only when settings.HIQLITE is false (default and recommended is true) and settings.DATABASE_URL points to a postgres database?
