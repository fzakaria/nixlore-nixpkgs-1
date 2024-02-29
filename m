From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] en-croissant: init at 0.9.2
Date: Thu, 29 Feb 2024 11:52:46 +0000
Message-ID: <271493.rc1507455191@nixpkgs.nixlore.dev>
In-Reply-To: <271493.patch.0c29cfcf56c0@nixpkgs.nixlore.dev>
References: <271493@nixpkgs.nixlore.dev> <271493.patch.0c29cfcf56c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271493#discussion_r1507455191
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/en-croissant/package.nix b/pkgs/by-name/en/en-croissant/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +    };
> +
> +    postPatch = ''
> +      mv package.json package.json.orig
> +      jq --raw-output ". * $pnpmPatch" package.json.orig > package.json
> +    '';
> +
> +    installPhase = ''

please keep the pre-/post-phase hooks
https://nix.dev/tutorials/packaging-existing-software#phases-and-hooks
