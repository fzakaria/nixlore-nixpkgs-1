From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meowlnir: init service
Date: Mon, 12 May 2025 15:59:57 +0000
Message-ID: <389114.rc2085001790@nixpkgs.nixlore.dev>
In-Reply-To: <389114.rc2014599765@nixpkgs.nixlore.dev>
References: <389114@nixpkgs.nixlore.dev> <389114.rc2014599765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389114#discussion_r2085001790
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/meowlnir.nix b/nixos/modules/services/matrix/meowlnir.nix
> @@ -0,0 +1,263 @@
> [...]
> +
> +  settingsFile = "${cfg.dataDir}/config.yaml";
> +  settingsFileUnsubstituted = format.generate "meowlnir-config-unsubstituted.yaml" cfg.settings;
> +
> +  registrationFile = "${cfg.dataDir}/registration.yaml";
> +  registrationFileUnsubstituted = format.generate "meowlnir-registration-unsubstituted.yaml" cfg.registration;
> +
> +  mkDefaults = lib.mapAttrsRecursive (n: v: lib.mkDefault v);

No it doesn't. recursiveUpdate doesn't recurse into lists either.

RFC42's only example uses dedicated options inside the freeform attribute-set.
I wonder if that's just the simplest way to go.
