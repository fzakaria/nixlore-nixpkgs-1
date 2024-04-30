From: "rjpcasalino" <rjpcasalino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild: Add missing passed-through options to man page and completion
Date: Tue, 30 Apr 2024 03:15:32 +0000
Message-ID: <305639.rc1584074946@nixpkgs.nixlore.dev>
In-Reply-To: <305639.patch.aa3dce3b5a0c@nixpkgs.nixlore.dev>
References: <305639@nixpkgs.nixlore.dev> <305639.patch.aa3dce3b5a0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305639#discussion_r1584074946
X-GitHub-Login: rjpcasalino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/_nixos-rebuild b/pkgs/os-specific/linux/nixos-rebuild/_nixos-rebuild
> @@ -71,7 +72,14 @@ _nixos-rebuild() {
> [...]
> +    --quiet
> +    --print-build-logs -L
> +    --no-build-output -Q
> +    --fallback
> +    --refresh
> +    --repair
>      -I # NIX_PATH
> +    --offline # --no-net not suggested, deprecated

`--no=net` is preferred over `offline` nowadays? - I only comment because I used `offline` recently to bypass my DHCP not working and not wanting to remember the right commands to fix it manually - for minor changes that _shouldn't_ require an internet connection what's the best way to run `rebuild` if any?
