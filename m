From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] samrewritten: fix `.desktop` file
Date: Mon, 19 Aug 2024 23:22:04 +0000
Message-ID: <335940.rc1722501178@nixpkgs.nixlore.dev>
In-Reply-To: <335940.patch.85a6ff509f7c@nixpkgs.nixlore.dev>
References: <335940@nixpkgs.nixlore.dev> <335940.patch.85a6ff509f7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335940#discussion_r1722501178
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/samrewritten/package.nix b/pkgs/by-name/sa/samrewritten/package.nix
> @@ -35,6 +34,11 @@ stdenv.mkDerivation (finalAttrs: {
>      yajl
>    ];
>  
> +  postInstall = ''
> +    substituteInPlace $out/share/applications/samrewritten.desktop \
> +      --replace "Exec=/usr/bin/samrewritten" "Exec=$out/bin/samrewritten"

```suggestion
      --replace-fail "Exec=/usr/bin/samrewritten" "Exec=samrewritten"
```
see https://github.com/NixOS/nixpkgs/issues/308324
