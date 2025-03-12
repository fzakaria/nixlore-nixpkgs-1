From: "goyalyashpal" <goyalyashpal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Refactor nixos/bash prompt using bash function
Date: Wed, 12 Mar 2025 19:17:12 +0000
Message-ID: <389305.rc1992152038@nixpkgs.nixlore.dev>
In-Reply-To: <389305.patch.e6b7b636e376@nixpkgs.nixlore.dev>
References: <389305@nixpkgs.nixlore.dev> <389305.patch.e6b7b636e376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389305#discussion_r1992152038
X-GitHub-Login: goyalyashpal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/bash/bash.nix b/nixos/modules/programs/bash/bash.nix
> @@ -87,7 +87,7 @@ in
>                return
>              fi
>  
> -            PROMPT_COLOR="1;31m"
> +            local PROMPT_COLOR="1;31m"

this use of `local` is based on the observation that this bash variable ain't used anywhere outside this prompt configuration (atleast in this file).
