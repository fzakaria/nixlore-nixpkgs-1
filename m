From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ir.lv2: use new src
Date: Tue, 06 Feb 2024 22:01:28 +0000
Message-ID: <286798.rc1480589747@nixpkgs.nixlore.dev>
In-Reply-To: <286798.patch.bd720a1050f3@nixpkgs.nixlore.dev>
References: <286798@nixpkgs.nixlore.dev> <286798.patch.bd720a1050f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286798#discussion_r1480589747
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ir.lv2/default.nix b/pkgs/applications/audio/ir.lv2/default.nix
> @@ -1,25 +1,24 @@
> [...]
> -     find . -type f -exec fgrep -q LV2UI_Descriptor {} \; \
> -       -exec sed -i {} -e 's/const struct _\?LV2UI_Descriptor/const LV2UI_Descriptor/' \;
> -   '';
> +  # postPatch = ''
> +  #    # Fix build with lv2 1.18: https://github.com/tomszilagyi/ir.lv2/pull/20
> +  #    find . -type f -exec fgrep -q LV2UI_Descriptor {} \; \
> +  #      -exec sed -i {} -e 's/const struct _\?LV2UI_Descriptor/const LV2UI_Descriptor/' \;
> +  #  '';

I guess this can simply be dropped instead of commented out?
