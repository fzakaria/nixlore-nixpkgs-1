From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: Support remote databases
Date: Sat, 18 Jan 2025 14:51:29 +0000
Message-ID: <368137.rc1921085757@nixpkgs.nixlore.dev>
In-Reply-To: <368137.patch.fe0b1ecf0a05@nixpkgs.nixlore.dev>
References: <368137@nixpkgs.nixlore.dev> <368137.patch.fe0b1ecf0a05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368137#discussion_r1921085757
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -374,6 +375,7 @@ in
>          User = cfg.user;
>          ExecStart = "${cfg.package}/bin/paperless-ngx document_consumer";
>          Restart = "on-failure";
> +        PrivateNetwork = lib.mkIf cfg.database.createLocally true;

(Here too.)
