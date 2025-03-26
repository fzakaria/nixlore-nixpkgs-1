From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meowlnir: init service
Date: Wed, 26 Mar 2025 16:49:56 +0000
Message-ID: <389114.rc2014598279@nixpkgs.nixlore.dev>
In-Reply-To: <389114.patch.9d8e600b9dd9@nixpkgs.nixlore.dev>
References: <389114@nixpkgs.nixlore.dev> <389114.patch.9d8e600b9dd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389114#discussion_r2014598279
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/meowlnir.nix b/nixos/modules/services/matrix/meowlnir.nix
> @@ -0,0 +1,263 @@
> [...]
> +          report_room = "!reportroom:example.com";
> +        };
> +        synapse_db = {
> +          type = "postgres";
> +          uri = "postgres://meowlnir:meowlnir@localhost/matrix-synapse?sslmode=disable";
> +        };
> +      };
> +      default = defaultConfig;

Does this actually work as intended?
Doing `default = ` means that the entire declaration is set with `mkOptionDefault`, so I'd expect setting `services.meowlnir.settings.foo = 1;` to discard all defaults now.
