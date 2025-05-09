From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meowlnir: init service
Date: Fri, 09 May 2025 14:19:32 +0000
Message-ID: <389114.rc2081790642@nixpkgs.nixlore.dev>
In-Reply-To: <389114.rc2014599765@nixpkgs.nixlore.dev>
References: <389114@nixpkgs.nixlore.dev> <389114.rc2014599765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389114#discussion_r2081790642
X-GitHub-Login: sumnerevans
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

The apply might save us here? I'm really not sure what the best approach is for this. https://github.com/NixOS/nixpkgs/pull/389114/files#diff-f4f9ef04020c1a34e25e3c790873c1b5fa8cf6576cbcad5f1de2d6230be3ae59R22
