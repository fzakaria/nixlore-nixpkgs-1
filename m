From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starpu: init at 1.4.7
Date: Tue, 10 Jun 2025 17:37:27 +0000
Message-ID: <384975.rc2138450669@nixpkgs.nixlore.dev>
In-Reply-To: <384975.patch.660e51dd5f7f@nixpkgs.nixlore.dev>
References: <384975@nixpkgs.nixlore.dev> <384975.patch.660e51dd5f7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384975#discussion_r2138450669
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/starpu/package.nix b/pkgs/by-name/st/starpu/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +
> +  postConfigure = ''
> +    # Patch shebangs recursively because a lot of scripts are used
> +    shopt -s globstar
> +    patchShebangs --build **/*.sh
> +
> +    # this line removes a bug where value of $HOME is set to a non-writable /homeless-shelter dir
> +    export HOME=$(pwd)

That's not a bug, try to use `writableTmpDirAsHomeHook` instead.
