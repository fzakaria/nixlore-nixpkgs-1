From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wemeet: init at 3.19.2.400
Date: Fri, 28 Feb 2025 06:59:56 +0000
Message-ID: <379095.rc1974905212@nixpkgs.nixlore.dev>
In-Reply-To: <379095.rc1973722897@nixpkgs.nixlore.dev>
References: <379095@nixpkgs.nixlore.dev> <379095.rc1973722897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379095#discussion_r1974905212
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wemeet/package.nix b/pkgs/by-name/we/wemeet/package.nix
> @@ -0,0 +1,250 @@
> [...]
> +
> +    src = fetchgit {
> +      url = "https://aur.archlinux.org/wemeet-bin.git";
> +      rev = "8f03fbc4d5ae263ed7e670473886cfa1c146aecc";
> +      hash = "sha256-ExzLCIoLu4KxaoeWNhMXixdlDTIwuPiYZkO+XVK8X10=";
> +    };
> +
> +    dontWrapQtApps = true;

It's necessary. Some qt dependencies appear in `buildInputs`, which add `qtPreHook` to `setupHook`.

Without `dontWrapQtApps` the building will fail.
