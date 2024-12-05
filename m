From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opengist: 1.7.5 -> 1.8.3
Date: Thu, 05 Dec 2024 16:45:44 +0000
Message-ID: <354830.rc1871742622@nixpkgs.nixlore.dev>
In-Reply-To: <354830.patch.cb8dd4a8adc9@nixpkgs.nixlore.dev>
References: <354830@nixpkgs.nixlore.dev> <354830.patch.cb8dd4a8adc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354830#discussion_r1871742622
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opengist/package.nix b/pkgs/by-name/op/opengist/package.nix
> @@ -3,39 +3,35 @@
> [...]
> +      })
>      ];
> -
>      # npm complains of "invalid package". shrug. we can give it a version.
> -    preBuild = ''
> -      jq '.version = "${version}"' package.json | sponge package.json
> +    postPatch = ''
> +      ${jq}/bin/jq '.version = "${version}"' package.json | ${moreutils}/bin/sponge package.json

```suggestion
      ${lib.getExe jq} '.version = "${version}"' package.json | ${lib.getExe' moreutils "sponge"} package.json
```
