From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmotor: init at 0.6.0
Date: Sat, 26 Apr 2025 10:25:32 +0000
Message-ID: <398395.rc2061253020@nixpkgs.nixlore.dev>
In-Reply-To: <398395.patch.fb5298593be2@nixpkgs.nixlore.dev>
References: <398395@nixpkgs.nixlore.dev> <398395.patch.fb5298593be2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398395#discussion_r2061253020
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openmotor/package.nix b/pkgs/by-name/op/openmotor/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +
> +  # The program's entrypoint is main.py (which calls app.py), neither of which are in
> +  # in a proper python module - so we do some chicanery and copy them to opt, add a
> +  # shebang so that main.py is executable, and link it to bin
> +  postInstall = ''
> +    mkdir -p $out/{opt,bin}
> +    cp main.py app.py $out/opt/
> +    sed -i '1 i\#!/usr/bin/env python3' $out/opt/main.py

I think you want `python3.executable`
