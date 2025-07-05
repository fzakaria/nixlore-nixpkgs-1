From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eiffelstudio: init at 25.02.98732
Date: Sat, 05 Jul 2025 04:21:22 +0000
Message-ID: <422556.rc2186582107@nixpkgs.nixlore.dev>
In-Reply-To: <422556.rc2186500394@nixpkgs.nixlore.dev>
References: <422556@nixpkgs.nixlore.dev> <422556.rc2186500394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422556#discussion_r2186582107
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eiffelstudio/package.nix b/pkgs/by-name/ei/eiffelstudio/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +  #patches = [ ./build-debugging.patch ]; # Leaving this here in case I need it later
> +  postPatch = ''
> +    # A script inside this tarball depends on hardcoded coreutils + gnused paths
> +    tar -xf c.tar.bz2
> +
> +    # All of these (not shebang) references to /bin must be replaced
> +    for i in cp ln mv rm; do
> +      substituteInPlace C/CONFIGS/${platformName} --replace-fail "/bin/$i" "${pkgs.coreutils}/bin/$i"

We probably can, I will try it. It would certainly make the replacement easier.
