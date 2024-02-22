From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] byobu: 5.133 -> 6.12
Date: Thu, 22 Feb 2024 19:33:04 +0000
Message-ID: <290328.rc1499818784@nixpkgs.nixlore.dev>
In-Reply-To: <290328.patch.38a30e160df3@nixpkgs.nixlore.dev>
References: <290328@nixpkgs.nixlore.dev> <290328.patch.38a30e160df3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290328#discussion_r1499818784
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/by/byobu/package.nix b/pkgs/by-name/by/byobu/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +  strictDeps = true;
> +
> +  postPatch = ''
> +    for file in usr/bin/byobu-export.in usr/lib/byobu/menu; do
> +      substituteInPlace $file \
> +        --replace "gettext" "${gettext}/bin/gettext"
> +    done
> +    unset file

```suggestion
```
we don't really need to unset those variables
