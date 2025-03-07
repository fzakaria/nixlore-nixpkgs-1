From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/crowdsec: init
Date: Fri, 07 Mar 2025 12:35:52 +0000
Message-ID: <387625.rc1984985643@nixpkgs.nixlore.dev>
In-Reply-To: <387625.patch.f3e14e4cc453@nixpkgs.nixlore.dev>
References: <387625@nixpkgs.nixlore.dev> <387625.patch.f3e14e4cc453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387625#discussion_r1984985643
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -0,0 +1,841 @@
> [...]
> +      localProfilesFile = pkgs.writeText "local_profiles.yaml" (
> +        lib.strings.concatMapStringsSep "\n---\n" (filename: builtins.readFile filename) (
> +          map (prof: format.generate "profile.yaml" prof) cfg.localConfig.profiles
> +        )
> +      );
> +      localAcquisisionFile = pkgs.writeText "local_acquisisions.yaml" (
> +        lib.strings.concatMapStringsSep "\n---\n" (filename: builtins.readFile filename) (
> +          map (prof: format.generate "acquisition.yaml" prof) cfg.localConfig.acquisitions

This generates a ton of derivations and does IFD. If we use `builtins.toJSON` it's still compatible and significantly more performant.
