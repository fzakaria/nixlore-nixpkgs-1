From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Sat, 18 Nov 2023 23:29:09 +0000
Message-ID: <265783.rc1398286776@nixpkgs.nixlore.dev>
In-Reply-To: <265783.rc1398057975@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev> <265783.rc1398057975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1398286776
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-directory-connector/package.nix b/pkgs/by-name/bi/bitwarden-directory-connector/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +    makeCacheWritable = true;
> +    npmBuildScript = "build:cli:prod";
> +
> +    installPhase = ''
> +      runHook preInstall
> +      mkdir -p $out/bin
> +      cp -R {build-cli,node_modules} $out

"FHS" stands for "Filesystem Hierarchy Standard". It's the standard for where various files go on normal linux (`/bin`, `/etc`, `/share`, etc) which nix, of course, throws out the window so we can put everything in the nix store... then we go outside and grab it again (kind of) as a standard for how the directory structure *inside* derivation outputs should often be structured. We don't use `usr`, but we mostly follow the rest of the standard.

In this case, the issue is that `build-cli` and `node_modules` shouldn't be directly in `$out`. Just like you wouldn't put those directly in `/` on a normal linux distro. It should be sufficient to copy both `build-cli` and `node-modules` into `$out/libexec/bitwarden-directory-connector` or something like that.
