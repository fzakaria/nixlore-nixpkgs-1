From: "aprilthepink" <aprilthepink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sharkey wip (dont merge yet)
Date: Wed, 20 Mar 2024 14:15:26 +0000
Message-ID: <296697.rc1532158032@nixpkgs.nixlore.dev>
In-Reply-To: <296697.rc1527690680@nixpkgs.nixlore.dev>
References: <296697@nixpkgs.nixlore.dev> <296697.rc1527690680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296697#discussion_r1532158032
X-GitHub-Login: aprilthepink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/sharkey/package.nix b/pkgs/by-name/sh/sharkey/package.nix
> @@ -0,0 +1,158 @@
> [...]
> +          cpu = [ "x64" "arm64" ];
> +        };
> +      };
> +
> +      postPatch = ''
> +        mv package.json package.json.orig
> +        jq --raw-output ". * $pnpmPatch" package.json.orig > package.json
> +      '';

hmm, how can we execute scripts without making it unreproducible?
