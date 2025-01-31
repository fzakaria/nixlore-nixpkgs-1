From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-unroll: init at 0-unstable-2024-11-04
Date: Fri, 31 Jan 2025 07:38:05 +0000
Message-ID: <377968.rc1936798684@nixpkgs.nixlore.dev>
In-Reply-To: <377968.patch.4614fc3c9d2c@nixpkgs.nixlore.dev>
References: <377968@nixpkgs.nixlore.dev> <377968.patch.4614fc3c9d2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377968#discussion_r1936798684
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-unroll/package.nix b/pkgs/by-name/gi/git-unroll/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    repo = "git-unroll";
> +    rev = "9243bb8a6a9f6875e21a5c64320b66f7fdaf9b3f";
> +    hash = "sha256-1MjbB1EVgmU0HlUibrKOkjmxQ8wseocSJENiAqyHcjU=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace unroll \
> +      --replace-fail "#! /usr/bin/env nix-shell" "" \

```suggestion
      --replace-fail "#! /usr/bin/env nix-shell" "#!/usr/bin/env bash" \
```
