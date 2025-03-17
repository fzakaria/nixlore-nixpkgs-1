From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/firezone: init module and packages
Date: Mon, 17 Mar 2025 15:41:36 +0000
Message-ID: <374647.rc1999058814@nixpkgs.nixlore.dev>
In-Reply-To: <374647.patch.2fcd77b3af07@nixpkgs.nixlore.dev>
References: <374647@nixpkgs.nixlore.dev> <374647.patch.2fcd77b3af07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374647#discussion_r1999058814
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firezone-server/package.nix b/pkgs/by-name/fi/firezone-server/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +      rev = "09fb5f927410503b0d6e7fc6cf6a2ba06cb5a281";
> +      hash = "sha256-1CZBFhOwX0DfXykPQ9tzn4tHg2tSnByXEPtlZleHK5k=";
> +
> +      # This is necessary to allow sending mails via SMTP, as the default
> +      # SMTP adapter is current broken: https://github.com/swoosh/swoosh/issues/785
> +      postFetch = ''
> +        ${lib.getExe gitMinimal} -C $out apply ${./0000-add-mua.patch}
> +      '';

Does this need to be done in the fetcher? e.g. could it be a regular patch instead?
