From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/opsdroid: init
Date: Sat, 01 Jun 2024 17:48:00 +0000
Message-ID: <274848.rc1623257415@nixpkgs.nixlore.dev>
In-Reply-To: <274848.patch.8ec9a0500f71@nixpkgs.nixlore.dev>
References: <274848@nixpkgs.nixlore.dev> <274848.patch.8ec9a0500f71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274848#discussion_r1623257415
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/opsdroid/default.nix b/pkgs/applications/networking/opsdroid/default.nix
> @@ -1,16 +1,34 @@
> [...]
> +      hash = "sha256-ahE0FVgwxIM3HmF2WFChmBeyuPbhUyYyD/YPfcMmu9k=";
> +    })
> +    #
> +    # This patch makes opsdroid functional on spec compliant homeservers.
> +    # https://github.com/opsdroid/opsdroid/pull/2017
> +    (fetchpatch {
> +      name = "matrix-connector-spec-compliance.patch";
> +      url = "https://github.com/opsdroid/opsdroid/pull/2017/commits/d2aae1f6648daf6fbd7b33370506f57df1be6f06.patch";

this patch has been released in a new version. can you do the bump?

(note that fetching commits from pull requests is fragile: force-pushing the PR may break the link)
