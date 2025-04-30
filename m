From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labels: add backport label for automatic browser updates
Date: Wed, 30 Apr 2025 12:29:38 +0000
Message-ID: <402304.rc2068563880@nixpkgs.nixlore.dev>
In-Reply-To: <402304.patch.189dd476d41f@nixpkgs.nixlore.dev>
References: <402304@nixpkgs.nixlore.dev> <402304.patch.189dd476d41f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402304#discussion_r2068563880
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/labeler-no-sync.yml b/.github/labeler-no-sync.yml
> @@ -7,6 +7,35 @@
> [...]
>          - ci/**/*.*
> +  - all:
> +    - head-branch:
> +      # r-ryantm's branches have this prefix.
> +      - ^auto-update/
> +    - changed-files:
> +      - any-glob-to-any-file:
> +        # Browser updates should always be backported.

On top of my head we likely also want:
* `pkgs/by-name/br/brave/**/*`
* `pkgs/by-name/mu/mullvad-browser/**/*`

I'm pretty sure we are still missing some...

We might also want to add `pkgs/development/libraries/webkitgtk/` which is browser adjacent.
