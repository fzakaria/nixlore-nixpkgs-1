From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meowlnir: init service
Date: Wed, 26 Mar 2025 16:50:54 +0000
Message-ID: <389114.rc2014599765@nixpkgs.nixlore.dev>
In-Reply-To: <389114.patch.9d8e600b9dd9@nixpkgs.nixlore.dev>
References: <389114@nixpkgs.nixlore.dev> <389114.patch.9d8e600b9dd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389114#discussion_r2014599765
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

`mapAttrsRecursive` does not go into lists, right? So setting `logging.writers = [ ... ]` would discard the default here I think.
