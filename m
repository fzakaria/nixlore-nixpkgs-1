From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrayUtilities: init
Date: Tue, 08 Apr 2025 15:58:11 +0000
Message-ID: <385960.rc2033525325@nixpkgs.nixlore.dev>
In-Reply-To: <385960.r2750516595@nixpkgs.nixlore.dev>
References: <385960@nixpkgs.nixlore.dev> <385960.r2750516595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385960#discussion_r2033525325
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/arrayUtilities/getElfFiles/getElfFiles.bash b/pkgs/build-support/setup-hooks/arrayUtilities/getElfFiles/getElfFiles.bash
> @@ -0,0 +1,47 @@
> [...]
> +  while IFS= read -r -d $'\0' file; do
> +    if ! isELF "$file"; then
> +      nixDebugLog "excluding $file because it's not an ELF file"
> +      continue
> +    fi
> +
> +    # NOTE: Since the input is sorted, the output is sorted by virtue of us iterating over it in order.
> +    nixInfoLog "including $file"

Nit: this info log doesn't have the context of what inclusion this  is. It also seems to be a pretty low value log IMO.
