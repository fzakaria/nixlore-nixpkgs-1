From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvisual: 0.4.1 -> 0.4.2
Date: Thu, 31 Oct 2024 17:07:13 +0000
Message-ID: <350851.rc1824852157@nixpkgs.nixlore.dev>
In-Reply-To: <350851@nixpkgs.nixlore.dev>
References: <350851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350851#discussion_r1824852157
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvisual/default.nix b/pkgs/development/libraries/libvisual/default.nix
> @@ -1,51 +1,35 @@
> [...]
> +    owner = "Libvisual";
> +    repo = pname;
> +    rev = "${pname}-${version}";
> +    hash = "sha256-bDnpQODXB2Z6hezVoh7c6cklp6qpyDzVBAnwZD8Gros=";
>    };
>  
> -  outputs = [ "out" "dev" ];
> +  sourceRoot = "${src.name}/${pname}";

sourceRoot should not have a reference to pname
```suggestion
  sourceRoot = "${src.name}/libvisual";
```
