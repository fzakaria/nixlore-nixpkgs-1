From: "viitorags" <viitorags@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pokemon-colorscripts: init at 2024-10-19-8fab453
Date: Fri, 30 May 2025 21:40:31 +0000
Message-ID: <412473.rc2116701328@nixpkgs.nixlore.dev>
In-Reply-To: <412473.rc2116670110@nixpkgs.nixlore.dev>
References: <412473@nixpkgs.nixlore.dev> <412473.rc2116670110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412473#discussion_r2116701328
X-GitHub-Login: viitorags
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pokemon-colorscripts/package.nix b/pkgs/by-name/po/pokemon-colorscripts/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    substituteInPlace install.sh --replace /usr/local $out
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/opt
> +    mkdir -p $out/bin
> +    ./install.sh
> +  '';

Hey! So, I tested this change, but it didn't work. When I removed the mkdir -p and only added runHook preInstall and postInstall, I got an error during the build:

```pgsql
ln: failed to create symbolic link '/nix/store/.../bin/pokemon-colorscripts': No such file or directory
```
It looks like the install.sh script doesn't create the directories by itself, so when it tries to put the files there, it just can't find the directory and fails.

So, I think in this case we really need to keep the mkdir -p to make sure the directories exist before running the script.

Thanks for the suggestion though!
