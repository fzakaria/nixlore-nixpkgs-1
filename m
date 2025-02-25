From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kazumi: 1.5.4 -> 1.5.6
Date: Tue, 25 Feb 2025 20:28:32 +0000
Message-ID: <380274.rc1970497700@nixpkgs.nixlore.dev>
In-Reply-To: <380274.patch.c5a489962fb4@nixpkgs.nixlore.dev>
References: <380274@nixpkgs.nixlore.dev> <380274.patch.c5a489962fb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380274#discussion_r1970497700
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kazumi/package.nix b/pkgs/by-name/ka/kazumi/package.nix
> @@ -89,25 +93,44 @@ flutter327.buildFlutterApplication rec {
> [...]
> +        ''
> +          cat $src/pubspec.lock | yq > $out
> +        '';
> +    updateScript = _experimental-update-script-combinators.sequence [
> +      (gitUpdater { })
> +      (_experimental-update-script-combinators.copyAttrOutputToFile "kazumi.pubspecSource" ./pubspec.lock.json)
> +    ];
> +  };

Could you split the update-script stuff into a separate commit (before the version bump), so that we can easily test it by dropping the update commit temporarily?
