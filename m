From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixedit: init at 1.0.0
Date: Thu, 17 Oct 2024 00:02:58 +0000
Message-ID: <349119.rc1803929065@nixpkgs.nixlore.dev>
In-Reply-To: <349119.rc1803924064@nixpkgs.nixlore.dev>
References: <349119@nixpkgs.nixlore.dev> <349119.rc1803924064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349119#discussion_r1803929065
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixedit/package.nix b/pkgs/by-name/ni/nixedit/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  '';
> +
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    if ! uname -a | grep "NixOS" > /dev/null; then
> +      echo "This package can only be installed on NixOS."
> +      exit 1
> +    fi

But it can be built on a non-NixOS machine and then run on a NixOS one. Otherwise the build wouldn't be reproducible.
