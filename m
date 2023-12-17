From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ssh3: init at 0.1.7, nixos/ssh3: init
Date: Sun, 17 Dec 2023 04:38:41 +0000
Message-ID: <274704.rc1429013653@nixpkgs.nixlore.dev>
In-Reply-To: <274704.patch.fb47bb5cfe80@nixpkgs.nixlore.dev>
References: <274704@nixpkgs.nixlore.dev> <274704.patch.fb47bb5cfe80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274704#discussion_r1429013653
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/ssh3/package.nix b/pkgs/by-name/ss/ssh3/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  vendorHash = "sha256-ZtKxAKNyMnZ8v96GUUm4EukdIJD+ITDW9kHOez7nYmg=";
> +
> +  ldflags = [ "-s" "-w" ];
> +
> +  postInstall = ''
> +    mv $out/bin/client $out/bin/ssh3
> +    mv $out/bin/server $out/bin/ssh3-server

On darwin, only the client is supported so far and the build currently fails with:
```
Building subPackage ./cli/server
# ssh3/util/linux_util
util/linux_util/linux_user.go:32:10: fatal error: 'shadow.h' file not found
#include <shadow.h>
```
Could you disable the server subpackage on `isDarwin`?

(do two binaries warrant a .out and .server?)
