From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune: 2023.08.05 -> 2024.05.09
Date: Sat, 11 May 2024 14:13:55 +0000
Message-ID: <310339.rc1597455332@nixpkgs.nixlore.dev>
In-Reply-To: <310339.rc1597439019@nixpkgs.nixlore.dev>
References: <310339@nixpkgs.nixlore.dev> <310339.rc1597439019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310339#discussion_r1597455332
X-GitHub-Login: wahjava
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

Thanks, fixed now.

```
❯ $(nix-build -A kakoune --no-out-link)/bin/kak -version
Kakoune v2024.05.09
```
