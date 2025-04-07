From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beetsPackages.extrafiles: move deprecation behind allowAliases
Date: Mon, 07 Apr 2025 07:50:13 +0000
Message-ID: <395778.rc2030651791@nixpkgs.nixlore.dev>
In-Reply-To: <395778.patch.f0afc91242e2@nixpkgs.nixlore.dev>
References: <395778@nixpkgs.nixlore.dev> <395778.patch.f0afc91242e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395778#discussion_r2030651791
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
> @@ -40,36 +41,40 @@ let
> [...]
> -  extrafiles = throw "extrafiles is unmaintained since 2020 and broken since beets 2.0.0";
> -})
> +    alternatives = callPackage ./plugins/alternatives.nix { beets = self.beets-minimal; };
> +    audible = callPackage ./plugins/audible.nix { beets = self.beets-minimal; };
> +    copyartifacts = callPackage ./plugins/copyartifacts.nix { beets = self.beets-minimal; };
> +  }
> +  // lib.optionalAttrs config.allowAliases {
> +    extrafiles = throw "extrafiles is unmaintained since 2020 and broken since beets 2.0.0";

Could you explain a bit the reasoning behind this change? Are you saying that we should remove completely such old `throw` lines, depending on whether aliases are enabled or not? I'm mostly perplexed why did you bother making such a minor change and sending a PR for it.
