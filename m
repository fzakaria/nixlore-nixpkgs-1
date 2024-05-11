From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune: 2023.08.05 -> 2024.05.09
Date: Sat, 11 May 2024 12:19:53 +0000
Message-ID: <310339.rc1597439019@nixpkgs.nixlore.dev>
In-Reply-To: <310339.patch.1f6513a145cc@nixpkgs.nixlore.dev>
References: <310339@nixpkgs.nixlore.dev> <310339.patch.1f6513a145cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310339#discussion_r1597439019
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune/default.nix b/pkgs/applications/editors/kakoune/default.nix
> @@ -1,30 +1,18 @@
> [...]
> -      hash = "sha256-M0jKaEDhkpvX+n7k8Jf2lWaRNy8bqZ1kRHR4eG4npss=";
> -    })
> -  ];
>    makeFlags = [ "debug=no" "PREFIX=${placeholder "out"}" ];
>  
>    preConfigure = ''
> -    export version="v${version}"
> +    export version="v${finalAttrs.version}"

This does not work any more. I suggest placing the version in a `.version` file in `postPatch`.
