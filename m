From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smartsynchronize: init at 4.6.0
Date: Tue, 08 Apr 2025 16:09:03 +0000
Message-ID: <390039.rc2033549059@nixpkgs.nixlore.dev>
In-Reply-To: <390039.rc2031722430@nixpkgs.nixlore.dev>
References: <390039@nixpkgs.nixlore.dev> <390039.rc2031722430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390039#discussion_r2033549059
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smartsynchronize/package.nix b/pkgs/by-name/sm/smartsynchronize/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +    sed -i $out/bin/smartsynchronize \
> +      -e '1i#!/bin/bash'
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    sed -i '/ --login/d' bin/smartsynchronize.sh

@tmssngr : I think this should be removed, there are no `--login` in this file:

```bash
$ cat bin/smartsynchronize.sh | grep '\--login'
# ..
```
This most likely was intended to prevent providing the login flag to smartgithg for some reason.
