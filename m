From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.scst: init at 3.8
Date: Wed, 06 Mar 2024 01:36:58 +0000
Message-ID: <293610.rc1513701514@nixpkgs.nixlore.dev>
In-Reply-To: <293610.patch.1afdea35d721@nixpkgs.nixlore.dev>
References: <293610@nixpkgs.nixlore.dev> <293610.patch.1afdea35d721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293610#discussion_r1513701514
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/scst/default.nix b/pkgs/os-specific/linux/scst/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  postPatch = ''
> +    shopt -s globstar
> +    substituteInPlace \
> +      **/Makefile \
> +      scripts/list-source-files \
> +      scripts/sign-modules \
> +      --replace-quiet "/bin/bash" "${bash}/bin/bash"

```suggestion
      --replace-quiet "/bin/bash" "${lib.getExe bash}"
```
